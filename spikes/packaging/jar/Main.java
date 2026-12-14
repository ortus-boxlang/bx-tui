import java.io.IOException;
import java.io.File;
import java.io.InputStream;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

/**
 * Spike C entry point of the single jar. BoxLang finds modules and classes on disk, not inside a jar, so this class
 * unpacks the folder `bundle/` of its own jar to a cache folder (once per jar) and then starts the BoxLang runtime
 * with that folder as its home and `bundle/app/run.bxs` as the script.
 */
public class Main {

	public static void main( String[] args ) throws Exception {
		File jar = new File( Main.class.getProtectionDomain().getCodeSource().getLocation().toURI() );
		String base = System.getenv( "XDG_CACHE_HOME" ) != null ? System.getenv( "XDG_CACHE_HOME" ) : System.getProperty( "user.home" ) + "/.cache";
		Path dir = Path.of( base, "bxtui-spike-jar", jar.length() + "-" + jar.lastModified() );
		Path ready = dir.resolve( ".ready" );
		if ( !Files.exists( ready ) ) {
			try ( JarFile jf = new JarFile( jar ) ) {
				Enumeration<JarEntry> entries = jf.entries();
				while ( entries.hasMoreElements() ) {
					JarEntry e = entries.nextElement();
					if ( !e.getName().startsWith( "bundle/" ) || e.isDirectory() ) {
						continue;
					}
					Path out = dir.resolve( e.getName().substring( "bundle/".length() ) ).normalize();
					if ( !out.startsWith( dir.normalize() ) ) {
						throw new IOException( "Blocked archive entry outside target: " + e.getName() );
					}
					Files.createDirectories( out.getParent() );
					try ( InputStream in = jf.getInputStream( e ) ) {
						Files.copy( in, out, StandardCopyOption.REPLACE_EXISTING );
					}
				}
			}
			Files.createDirectories( dir );
			Files.writeString( ready, "ok" );
		}
		List<String> boxArgs = new ArrayList<>();
		boxArgs.add( "--bx-home" );
		boxArgs.add( dir.resolve( "home" ).toString() );
		boxArgs.add( dir.resolve( "app/run.bxs" ).toString() );
		for ( String a : args ) {
			boxArgs.add( a );
		}
		ortus.boxlang.runtime.BoxRunner.main( boxArgs.toArray( new String[ 0 ] ) );
	}
}
