import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Stream;

/**
 * Launcher entry of the packaged demo app (spike).
 * 1. jpackage's --arguments are only DEFAULTS that a user argument replaces, so the script path is put in front of the user's arguments here.
 * 2. The BoxLang runtime home can only be set by the environment or by --bx-home.
 * 3. BoxLang writes into its home at startup (version.properties, class cache), and an installed app folder
 *    (/opt, /Applications, Program Files, a mounted dmg) is read only for the user. So the shipped home is copied once
 *    per user and per app version into the user's data folder, and that copy is the runtime home.
 */
public class DemoMain {

	public static void main( String[] args ) throws Exception {
		Path content = Path.of( System.getProperty( "demo.appdir" ) ).resolve( ".." ).resolve( "content" ).normalize();
		Path home = seedHome( content.resolve( "bxhome" ), System.getProperty( "jpackage.app-version", "dev" ) );
		List<String> all = new ArrayList<>( List.of(
		    "--bx-home", home.toString(),
		    content.resolve( "demo-app" ).resolve( "main.bxs" ).toString() ) );
		all.addAll( Arrays.asList( args ) );
		ortus.boxlang.runtime.BoxRunner.main( all.toArray( new String[ 0 ] ) );
	}

	private static Path dataDir() {
		String os = System.getProperty( "os.name" ).toLowerCase();
		String userHome = System.getProperty( "user.home" );
		if ( os.contains( "win" ) ) {
			String local = System.getenv( "LOCALAPPDATA" );
			return Path.of( local != null ? local : userHome, "demo" );
		}
		if ( os.contains( "mac" ) ) {
			return Path.of( userHome, "Library", "Application Support", "demo" );
		}
		String xdg = System.getenv( "XDG_DATA_HOME" );
		return xdg != null && !xdg.isEmpty() ? Path.of( xdg, "demo" ) : Path.of( userHome, ".local", "share", "demo" );
	}

	private static Path seedHome( Path shipped, String version ) throws IOException {
		Path target = dataDir().resolve( "bxhome" );
		Path marker = dataDir().resolve( "seeded-" + version );
		if ( !Files.exists( marker ) || !Files.isDirectory( target ) ) {
			if ( Files.exists( target ) ) {
				try ( Stream<Path> s = Files.walk( target ) ) {
					s.sorted( Comparator.reverseOrder() ).forEach( p -> p.toFile().delete() );
				}
			}
			try ( Stream<Path> s = Files.walk( shipped ) ) {
				for ( Path p : ( Iterable<Path> ) s::iterator ) {
					Path to = target.resolve( shipped.relativize( p ).toString() );
					if ( Files.isDirectory( p ) ) {
						Files.createDirectories( to );
					} else {
						Files.createDirectories( to.getParent() );
						Files.copy( p, to, StandardCopyOption.REPLACE_EXISTING );
					}
				}
			}
			Files.writeString( marker, version );
		}
		return target;
	}
}
