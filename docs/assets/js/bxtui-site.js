/*
 * Site behavior of the header, the wide pages and the docs tree (docs/.overrides/bootstrap/slots/header.bxm):
 *  - the skip link jumps to the main element
 *  - the copy buttons of the code cards on the home, tour and bxtop pages copy the text of the code beside them
 *  - the filter of the gallery shows one group of recordings
 * Without JavaScript every part still reads: the filter stays hidden and all recordings show.
 */
( function () {
	"use strict";

	function skipTarget() {
		var main = document.querySelector( "main" );
		var fallback = document.getElementById( "main-content" );
		if ( !main ) {
			return;
		}
		if ( fallback && fallback !== main ) {
			fallback.removeAttribute( "id" );
		}
		main.id = "main-content";
		main.setAttribute( "tabindex", "-1" );
	}

	function copyButtons() {
		document.querySelectorAll( "[data-copy]" ).forEach( function ( button ) {
			button.addEventListener( "click", function () {
				var card = button.closest( ".bt-term" );
				var code = card ? card.querySelector( "pre" ) : null;
				if ( !code || !navigator.clipboard ) {
					return;
				}
				var text = code.textContent.split( "\n" ).map( function ( line ) {
					return line.replace( /^\$ /, "" );
				} ).join( "\n" );
				navigator.clipboard.writeText( text ).then( function () {
					var label = button.textContent;
					button.textContent = "Copied";
					button.classList.add( "is-done" );
					setTimeout( function () {
						button.textContent = label;
						button.classList.remove( "is-done" );
					}, 1600 );
				} );
			} );
		} );
	}

	function galleryFilter() {
		var bar = document.querySelector( "[data-gallery-filter]" );
		if ( !bar ) {
			return;
		}
		bar.hidden = false;
		var items = document.querySelectorAll( "[data-gallery-item]" );
		var none = document.querySelector( ".bt-gallery-none" );
		function apply( id ) {
			var shown = 0;
			items.forEach( function ( item ) {
				var show = id === "all" || item.getAttribute( "data-category" ) === id;
				item.hidden = !show;
				if ( show ) {
					shown++;
				}
			} );
			bar.querySelectorAll( "button" ).forEach( function ( button ) {
				var on = button.getAttribute( "data-filter" ) === id;
				button.classList.toggle( "bt-on", on );
				button.setAttribute( "aria-pressed", on ? "true" : "false" );
			} );
			if ( none ) {
				none.hidden = shown > 0;
			}
		}
		bar.addEventListener( "click", function ( event ) {
			var button = event.target.closest( "button[data-filter]" );
			if ( button ) {
				apply( button.getAttribute( "data-filter" ) );
			}
		} );
	}

	function init() {
		skipTarget();
		copyButtons();
		galleryFilter();
	}

	if ( document.readyState === "loading" ) {
		document.addEventListener( "DOMContentLoaded", init );
	} else {
		init();
	}
}() );
