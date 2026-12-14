import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Launcher entry of the packaged demo app (spike). jpackage's --arguments are only DEFAULTS that a user argument replaces,
 * and the BoxLang runtime home can only be set by the environment or by --bx-home, so this class puts them in front of
 * whatever the user typed and hands over to the BoxLang runtime.
 */
public class DemoMain {
	public static void main( String[] args ) throws Exception {
		Path content = Path.of( System.getProperty( "demo.appdir" ) ).resolve( ".." ).resolve( "content" ).normalize();
		List<String> all = new ArrayList<>( List.of(
		    "--bx-home", content.resolve( "bxhome" ).toString(),
		    content.resolve( "demo-app" ).resolve( "main.bxs" ).toString() ) );
		all.addAll( Arrays.asList( args ) );
		ortus.boxlang.runtime.BoxRunner.main( all.toArray( new String[ 0 ] ) );
	}
}
