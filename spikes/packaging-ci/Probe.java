/** Diagnostic (spike): load the shaded jline Windows natives and print the whole cause chain. */
public class Probe {
	public static void main( String[] args ) throws Exception {
		try {
			Class.forName( "ortus.boxlang.modules.tui.shaded.org.jline.nativ.Kernel32" );
			System.out.println( "probe: Kernel32 class initialised" );
		} catch ( Throwable t ) {
			t.printStackTrace( System.out );
		}
	}
}
