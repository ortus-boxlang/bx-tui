package ortus.boxlang.modules.tui;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

import org.jline.terminal.Terminal;
import org.jline.terminal.TerminalBuilder;
import org.jline.terminal.impl.DumbTerminal;

import dev.tamboui.backend.jline3.JLineBackend;
import dev.tamboui.terminal.Backend;
import dev.tamboui.tui.event.Event;
import dev.tamboui.tui.event.EventParser;
import dev.tamboui.tui.event.KeyCode;
import dev.tamboui.tui.event.KeyEvent;
import dev.tamboui.tui.event.KeyModifiers;
import dev.tamboui.tui.event.MouseButton;
import dev.tamboui.tui.event.MouseEvent;
import dev.tamboui.tui.event.PasteEvent;
import dev.tamboui.tui.event.ResizeEvent;

/**
 * The only place in bx-tui that touches TamboUI and JLine. It gives the BoxLang engine what it needs from a terminal:
 * raw mode, the alternate screen, mouse capture, the size, text output and input events. Everything is plain Java
 * types (strings, numbers, maps), so BoxLang code never sees a shaded class.
 *
 * A bridge is either attached to the real terminal ({@link #open}) or to a sink ({@link #openSink}). A sink has no
 * terminal at all: output goes to a stream, and tests feed input with {@link #send}.
 *
 * Events come out as maps shaped like the arguments of the BoxLang Event builders:
 * <ul>
 * <li>{@code { type: "key", shortcut: "ctrl+k" }}</li>
 * <li>{@code { type: "mouse", mouseType: "press", x, y, button: "left", modifiers: [ "ctrl" ] }}</li>
 * <li>{@code { type: "resize", width, height }}</li>
 * <li>{@code { type: "paste", text }}</li>
 * </ul>
 */
public final class TerminalBridge implements AutoCloseable {

	private static final String							ESC		= "\u001b";

	private final Backend								backend;
	private final OutputStream							sink;
	private final boolean								fullscreen;
	private final boolean								mouse;
	private final BlockingQueue<Map<String, Object>>	queue	= new LinkedBlockingQueue<>();
	private volatile int								width;
	private volatile int								height;
	private boolean										closed	= false;

	private TerminalBridge( Backend backend, OutputStream sink, boolean fullscreen, boolean mouse, int width, int height ) {
		this.backend	= backend;
		this.sink		= sink;
		this.fullscreen	= fullscreen;
		this.mouse		= mouse;
		this.width		= width;
		this.height		= height;
	}

	/**
	 * Take over the real terminal.
	 *
	 * @param mode  "fullscreen" uses the alternate screen and restores it on close. "inline" draws in the scrollback.
	 * @param mouse true to receive mouse events
	 *
	 * @return The open bridge
	 *
	 * @throws IOException           When the terminal cannot be opened
	 * @throws IllegalStateException When there is no terminal
	 */
	public static TerminalBridge open( String mode, boolean mouse ) throws IOException {
		if ( !"fullscreen".equals( mode ) && !"inline".equals( mode ) ) {
			throw new IllegalArgumentException( "Unknown screen mode [" + mode + "]. Use fullscreen or inline." );
		}
		if ( !isInteractive() ) {
			throw new IllegalStateException( "There is no terminal on this process. Use the memory engine or inline plain text." );
		}
		boolean			fullscreen	= "fullscreen".equals( mode );
		JLineBackend	backend;
		ClassLoader		previous	= useModuleLoader();
		try {
			backend = new JLineBackend();
		} catch ( LinkageError e ) {
			// the JLine natives could not be bound, see isInteractive()
			throw new IllegalStateException( "The terminal library could not be loaded: " + e, e );
		} finally {
			Thread.currentThread().setContextClassLoader( previous );
		}
		backend.enableRawMode();
		if ( fullscreen ) {
			backend.enterAlternateScreen();
		}
		backend.hideCursor();
		if ( mouse ) {
			backend.enableMouseCapture();
		}
		dev.tamboui.layout.Size	size	= backend.size();
		TerminalBridge			bridge	= new TerminalBridge( backend, null, fullscreen, mouse, size.width(), size.height() );
		backend.onResize( () -> {
			try {
				dev.tamboui.layout.Size next = backend.size();
				bridge.width	= next.width();
				bridge.height	= next.height();
				bridge.queue.add( resizeMap( next.width(), next.height() ) );
			} catch ( IOException e ) {
				// the next poll reports the current size anyway
			}
		} );
		return bridge;
	}

	/**
	 * A bridge with no terminal. Output goes to the stream and input comes from {@link #send}.
	 *
	 * @param out    Where written text goes
	 * @param width  The columns to report
	 * @param height The rows to report
	 *
	 * @return The open bridge
	 */
	public static TerminalBridge openSink( OutputStream out, int width, int height ) {
		return new TerminalBridge( null, out, true, false, width, height );
	}

	/**
	 * Whether the process is attached to a real terminal.
	 *
	 * Creating a JLine terminal can fail with an {@link Error}, not only with an exception. The case that matters is
	 * an {@link UnsatisfiedLinkError} when the JNI natives of JLine cannot be bound (for example a relocated
	 * {@code org.jline.nativ} class on Windows). That means "no usable terminal", so it answers false instead of
	 * killing startup. Only {@link LinkageError} is caught: an {@link OutOfMemoryError} or {@link ThreadDeath} is
	 * never swallowed.
	 *
	 * @return True for a real terminal, false for a pipe, a file, CI, a dumb terminal or a terminal that cannot be created
	 */
	public static boolean isInteractive() {
		ClassLoader previous = useModuleLoader();
		try {
			return isInteractive( () -> TerminalBuilder.builder().system( true ).dumb( true ).build() );
		} finally {
			Thread.currentThread().setContextClassLoader( previous );
		}
	}

	/**
	 * The testable part of {@link #isInteractive()}: the terminal is created by the factory.
	 *
	 * @param factory Creates the terminal, may throw what JLine throws
	 *
	 * @return True for a real terminal, false when it is dumb or cannot be created
	 */
	static boolean isInteractive( TerminalFactory factory ) {
		try ( Terminal terminal = factory.create() ) {
			return ! ( terminal instanceof DumbTerminal ) && !Terminal.TYPE_DUMB.equals( terminal.getType() );
		} catch ( IOException | RuntimeException | LinkageError e ) {
			return false;
		}
	}

	/**
	 * Creates a JLine terminal. A seam so tests can make creation fail.
	 */
	@FunctionalInterface
	interface TerminalFactory {

		Terminal create() throws IOException;
	}

	/**
	 * JLine finds its terminal providers through the context class loader of the thread. Inside BoxLang that is not
	 * the loader of this module, so the provider files in the shaded jar would be invisible. Point it at this module
	 * while a terminal is created, and give the caller the old one back to restore.
	 *
	 * @return The context class loader that was set before
	 */
	private static ClassLoader useModuleLoader() {
		ClassLoader previous = Thread.currentThread().getContextClassLoader();
		Thread.currentThread().setContextClassLoader( TerminalBridge.class.getClassLoader() );
		return previous;
	}

	/**
	 * @return The columns now
	 */
	public int width() {
		return width;
	}

	/**
	 * @return The rows now
	 */
	public int height() {
		return height;
	}

	/**
	 * @return True when the mouse was asked for
	 */
	public boolean mouseEnabled() {
		return mouse;
	}

	/**
	 * @return True for the alternate screen, false for inline
	 */
	public boolean isFullscreen() {
		return fullscreen;
	}

	/**
	 * Write text to the terminal and flush it.
	 *
	 * @param text Plain text and ANSI sequences
	 *
	 * @throws IOException When the write fails
	 */
	public void write( String text ) throws IOException {
		if ( sink != null ) {
			sink.write( text.getBytes( StandardCharsets.UTF_8 ) );
			sink.flush();
			return;
		}
		backend.writeRaw( text );
		backend.flush();
	}

	/**
	 * Set the title of the terminal window.
	 *
	 * @param title The title
	 *
	 * @throws IOException When the write fails
	 */
	public void setTitle( String title ) throws IOException {
		write( ESC + "]0;" + title.replace( "\u0007", "" ) + "\u0007" );
	}

	/**
	 * Wait for the next event.
	 *
	 * @param timeoutMilliseconds How long to wait at most. 0 returns at once.
	 *
	 * @return The event map, or null when nothing arrived in time
	 *
	 * @throws IOException When reading fails
	 */
	public Map<String, Object> poll( long timeoutMilliseconds ) throws IOException {
		Map<String, Object> queued = queue.poll();
		if ( queued != null ) {
			return queued;
		}
		if ( backend == null ) {
			try {
				return timeoutMilliseconds > 0 ? queue.poll( timeoutMilliseconds, TimeUnit.MILLISECONDS ) : null;
			} catch ( InterruptedException e ) {
				Thread.currentThread().interrupt();
				return null;
			}
		}
		Event event = EventParser.readEvent( backend, ( int ) Math.max( 0, timeoutMilliseconds ) );
		return event == null ? queue.poll() : convert( event );
	}

	/**
	 * Put an event in the input queue. This is how tests drive a sink bridge.
	 *
	 * @param event An event map in the shape described on the class
	 */
	public void send( Map<String, Object> event ) {
		queue.add( event );
	}

	/**
	 * Give the terminal back. Safe to call more than once.
	 *
	 * @throws IOException When restoring fails
	 */
	@Override
	public void close() throws IOException {
		if ( closed ) {
			return;
		}
		closed = true;
		if ( backend == null ) {
			return;
		}
		try {
			if ( mouse ) {
				backend.disableMouseCapture();
			}
			backend.showCursor();
			if ( fullscreen ) {
				backend.leaveAlternateScreen();
			}
			backend.disableRawMode();
		} finally {
			backend.close();
		}
	}

	/**
	 * Turn a TamboUI event into an event map.
	 *
	 * @param event The TamboUI event
	 *
	 * @return The map, or null for an event bx-tui has no use for
	 */
	public static Map<String, Object> convert( Event event ) {
		if ( event instanceof KeyEvent key ) {
			String shortcut = shortcut( key );
			if ( shortcut == null || key.isRelease() ) {
				return null;
			}
			Map<String, Object> map = new LinkedHashMap<>();
			map.put( "type", "key" );
			map.put( "shortcut", shortcut );
			return map;
		}
		if ( event instanceof MouseEvent mouse ) {
			String type = switch ( mouse.kind() ) {
				case PRESS -> "press";
				case RELEASE -> "release";
				case DRAG -> "drag";
				case MOVE -> "move";
				case SCROLL_UP -> "scrollup";
				case SCROLL_DOWN -> "scrolldown";
				default -> null;
			};
			if ( type == null ) {
				return null;
			}
			Map<String, Object> map = new LinkedHashMap<>();
			map.put( "type", "mouse" );
			map.put( "mouseType", type );
			map.put( "x", mouse.x() );
			map.put( "y", mouse.y() );
			map.put( "button", button( mouse.button() ) );
			map.put( "modifiers", modifiers( mouse.modifiers() ) );
			return map;
		}
		if ( event instanceof ResizeEvent resize ) {
			return resizeMap( resize.width(), resize.height() );
		}
		if ( event instanceof PasteEvent paste ) {
			Map<String, Object> map = new LinkedHashMap<>();
			map.put( "type", "paste" );
			map.put( "text", paste.text() );
			return map;
		}
		return null;
	}

	private static Map<String, Object> resizeMap( int width, int height ) {
		Map<String, Object> map = new LinkedHashMap<>();
		map.put( "type", "resize" );
		map.put( "width", width );
		map.put( "height", height );
		return map;
	}

	private static String button( MouseButton button ) {
		if ( button == null ) {
			return "none";
		}
		return switch ( button ) {
			case LEFT -> "left";
			case MIDDLE -> "middle";
			case RIGHT -> "right";
			default -> "none";
		};
	}

	private static List<String> modifiers( KeyModifiers held ) {
		List<String> names = new ArrayList<>();
		if ( held.ctrl() ) {
			names.add( "ctrl" );
		}
		if ( held.alt() ) {
			names.add( "alt" );
		}
		if ( held.shift() ) {
			names.add( "shift" );
		}
		if ( held.superKey() || held.meta() ) {
			names.add( "meta" );
		}
		return names;
	}

	private static String shortcut( KeyEvent key ) {
		String name = keyName( key );
		if ( name == null ) {
			return null;
		}
		List<String> parts = modifiers( key.modifiers() );
		// a typed capital letter already carries shift: keep one shift and a lower case letter
		if ( key.code() == KeyCode.CHAR && name.length() == 1 && Character.isUpperCase( name.charAt( 0 ) ) ) {
			name = name.toLowerCase();
			if ( !parts.contains( "shift" ) ) {
				parts.add( "shift" );
			}
		}
		parts.add( name );
		return String.join( "+", parts );
	}

	private static String keyName( KeyEvent key ) {
		KeyCode code = key.code();
		if ( code == KeyCode.CHAR ) {
			int point = key.codePoint();
			if ( point == ' ' ) {
				return "space";
			}
			return point <= 0 ? null : new String( Character.toChars( point ) );
		}
		return switch ( code ) {
			case ENTER, KP_ENTER -> "enter";
			case ESCAPE -> "escape";
			case BACKSPACE -> "backspace";
			case TAB -> "tab";
			case DELETE, KP_DELETE -> "delete";
			case INSERT, KP_INSERT -> "insert";
			case UP, KP_UP -> "up";
			case DOWN, KP_DOWN -> "down";
			case LEFT, KP_LEFT -> "left";
			case RIGHT, KP_RIGHT -> "right";
			case HOME, KP_HOME -> "home";
			case END, KP_END -> "end";
			case PAGE_UP, KP_PAGE_UP -> "pageup";
			case PAGE_DOWN, KP_PAGE_DOWN -> "pagedown";
			default -> {
				String text = code.name();
				if ( text.matches( "F([1-9]|1[0-9]|2[0-4])" ) ) {
					yield text.toLowerCase();
				}
				yield null;
			}
		};
	}
}
