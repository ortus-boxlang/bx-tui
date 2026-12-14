/*
 * Site behavior of the header and the docs tree (docs/.overrides/bootstrap/slots/header.bxm):
 *  - the skip link jumps to the main element
 *  - the BoxLang ecosystem menu closes on Escape, on a click outside and when focus leaves it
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

	function ecosystem() {
		var menus = document.querySelectorAll( "details.bx-eco" );
		menus.forEach( function ( menu ) {
			menu.addEventListener( "keydown", function ( event ) {
				if ( event.key === "Escape" && menu.open ) {
					menu.open = false;
					var summary = menu.querySelector( "summary" );
					if ( summary ) {
						summary.focus();
					}
				}
			} );
			menu.addEventListener( "focusout", function ( event ) {
				if ( menu.open && event.relatedTarget && !menu.contains( event.relatedTarget ) ) {
					menu.open = false;
				}
			} );
		} );
		document.addEventListener( "click", function ( event ) {
			menus.forEach( function ( menu ) {
				if ( menu.open && !menu.contains( event.target ) ) {
					menu.open = false;
				}
			} );
		} );
	}

	function init() {
		skipTarget();
		ecosystem();
	}

	if ( document.readyState === "loading" ) {
		document.addEventListener( "DOMContentLoaded", init );
	} else {
		init();
	}
} )();
