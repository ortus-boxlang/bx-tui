package ortus.boxlang.modules.tui;

import static com.google.common.truth.Truth.assertThat;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import dev.tamboui.tui.event.KeyCode;
import dev.tamboui.tui.event.KeyEvent;
import dev.tamboui.tui.event.KeyModifiers;
import dev.tamboui.tui.event.MouseEvent;
import dev.tamboui.tui.event.MouseButton;
import dev.tamboui.tui.event.PasteEvent;
import dev.tamboui.tui.event.ResizeEvent;

/**
 * Specs for TerminalBridge. No real terminal is used: a sink bridge writes to memory and takes events from send().
 */
class TerminalBridgeTest {

	@Test
	@DisplayName( "isInteractive is false, not an Error, when the JLine natives cannot be linked" )
	void interactiveSurvivesLinkageError() {
		assertThat( TerminalBridge.isInteractive( () -> {
			throw new UnsatisfiedLinkError( "'void org.jline.nativ.Kernel32.init()'" );
		} ) ).isFalse();
		assertThat( TerminalBridge.isInteractive( () -> {
			throw new NoClassDefFoundError( "org/jline/nativ/Kernel32" );
		} ) ).isFalse();
		assertThat( TerminalBridge.isInteractive( () -> {
			throw new IOException( "no terminal" );
		} ) ).isFalse();
	}

	@Test
	@DisplayName( "isInteractive does not swallow an OutOfMemoryError" )
	void interactiveKeepsOutOfMemory() {
		assertThrows( OutOfMemoryError.class, () -> TerminalBridge.isInteractive( () -> {
			throw new OutOfMemoryError();
		} ) );
	}

	@Test
	@DisplayName( "A sink reports its size and collects what is written" )
	void sinkWritesAndReportsSize() throws IOException {
		var	out		= new ByteArrayOutputStream();
		var	bridge	= TerminalBridge.openSink( out, 80, 24 );
		bridge.write( "hello" );
		bridge.setTitle( "Demo" );
		assertThat( bridge.width() ).isEqualTo( 80 );
		assertThat( bridge.height() ).isEqualTo( 24 );
		assertThat( out.toString( StandardCharsets.UTF_8 ) ).isEqualTo( "hello\u001b]0;Demo\u0007" );
		bridge.close();
		bridge.close();
	}

	@Test
	@DisplayName( "poll returns queued events in order and null when idle" )
	void pollOrder() throws IOException {
		var bridge = TerminalBridge.openSink( new ByteArrayOutputStream(), 10, 5 );
		assertThat( bridge.poll( 0 ) ).isNull();
		bridge.send( Map.of( "type", "key", "shortcut", "a" ) );
		bridge.send( Map.of( "type", "key", "shortcut", "b" ) );
		assertThat( bridge.poll( 0 ).get( "shortcut" ) ).isEqualTo( "a" );
		assertThat( bridge.poll( 10 ).get( "shortcut" ) ).isEqualTo( "b" );
		assertThat( bridge.poll( 5 ) ).isNull();
	}

	@Test
	@DisplayName( "Keys become shortcuts" )
	void keys() {
		assertThat( TerminalBridge.convert( KeyEvent.ofChar( 'k', KeyModifiers.CTRL ) ).get( "shortcut" ) ).isEqualTo( "ctrl+k" );
		assertThat( TerminalBridge.convert( KeyEvent.ofChar( 'q' ) ).get( "shortcut" ) ).isEqualTo( "q" );
		assertThat( TerminalBridge.convert( KeyEvent.ofChar( 'Q' ) ).get( "shortcut" ) ).isEqualTo( "shift+q" );
		assertThat( TerminalBridge.convert( KeyEvent.ofChar( ' ' ) ).get( "shortcut" ) ).isEqualTo( "space" );
		assertThat( TerminalBridge.convert( KeyEvent.ofKey( KeyCode.PAGE_DOWN ) ).get( "shortcut" ) ).isEqualTo( "pagedown" );
		assertThat( TerminalBridge.convert( KeyEvent.ofKey( KeyCode.ENTER, KeyModifiers.ALT ) ).get( "shortcut" ) ).isEqualTo( "alt+enter" );
		assertThat( TerminalBridge.convert( KeyEvent.ofKey( KeyCode.F5 ) ).get( "shortcut" ) ).isEqualTo( "f5" );
		assertThat( TerminalBridge.convert( KeyEvent.ofKey( KeyCode.CAPS_LOCK ) ) ).isNull();
	}

	@Test
	@DisplayName( "Mouse actions keep their cell, button and modifiers" )
	void mouse() {
		Map<String, Object> press = TerminalBridge.convert( MouseEvent.press( MouseButton.LEFT, 12, 4 ) );
		assertThat( press.get( "type" ) ).isEqualTo( "mouse" );
		assertThat( press.get( "mouseType" ) ).isEqualTo( "press" );
		assertThat( press.get( "x" ) ).isEqualTo( 12 );
		assertThat( press.get( "y" ) ).isEqualTo( 4 );
		assertThat( press.get( "button" ) ).isEqualTo( "left" );
		assertThat( press.get( "modifiers" ) ).isEqualTo( List.of() );
		assertThat( TerminalBridge.convert( MouseEvent.scrollUp( 1, 2 ) ).get( "mouseType" ) ).isEqualTo( "scrollup" );
		assertThat( TerminalBridge.convert( MouseEvent.scrollDown( 1, 2 ) ).get( "mouseType" ) ).isEqualTo( "scrolldown" );
		assertThat( TerminalBridge.convert( MouseEvent.drag( MouseButton.RIGHT, 3, 3 ) ).get( "button" ) ).isEqualTo( "right" );
		assertThat( TerminalBridge.convert( MouseEvent.move( 3, 3 ) ).get( "mouseType" ) ).isEqualTo( "move" );
		assertThat( TerminalBridge.convert( MouseEvent.scrollLeft( 1, 1 ) ) ).isNull();
	}

	@Test
	@DisplayName( "Resize and paste events carry their data" )
	void resizeAndPaste() {
		Map<String, Object> resize = TerminalBridge.convert( ResizeEvent.of( 100, 30 ) );
		assertThat( resize.get( "type" ) ).isEqualTo( "resize" );
		assertThat( resize.get( "width" ) ).isEqualTo( 100 );
		assertThat( resize.get( "height" ) ).isEqualTo( 30 );
		assertThat( TerminalBridge.convert( new PasteEvent( "pasted" ) ).get( "text" ) ).isEqualTo( "pasted" );
	}

	@Test
	@DisplayName( "An unknown screen mode is refused before any terminal is touched" )
	void badMode() {
		assertThrows( IllegalArgumentException.class, () -> TerminalBridge.open( "sideways", false ) );
	}
}
