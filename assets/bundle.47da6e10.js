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

;
/*
 * bx-tui replay player.
 *
 * Plays an asciicast v2 recording (the .cast files in docs/assets/recordings) in an xterm.js terminal.
 * Nothing runs live: the file is read, the output events are written to the terminal on a timeline.
 *
 * Markup (the gallery and the home page write it, see docs/guides/replay-gallery.md):
 *
 *   <figure class="replay" data-replay data-cast="/assets/recordings/bxtop.cast" data-cols="100" data-rows="30"
 *           data-title="bxtop" data-autoplay data-loop data-poster="0.45" data-idle="1.5" data-speed="1">
 *     <div class="replay__frame"></div>
 *     <div class="replay__bar"></div>
 *   </figure>
 *
 * Behavior:
 *   - xterm.js is loaded from jsdelivr (pinned, with integrity hashes) and the cast is fetched only when the player
 *     comes near the viewport. The frame reserves its space from data-cols and data-rows, so nothing moves.
 *   - A pause longer than the idle limit (data-idle, else idle_time_limit of the cast, else 1.5 s) is played as the limit.
 *   - prefers-reduced-motion: no autoplay, the player starts paused on a still frame.
 *   - The terminal keeps the recorded columns and rows and is scaled with a CSS transform to the width of the frame,
 *     so a phone shows the same screen as a desktop. (The fit addon changes the columns, which would break the layout.)
 *   - Controls are native buttons, a range input and a select. Space or K play and pause, the arrows seek 5 seconds,
 *     R restarts, while the player has focus.
 */
( function () {
	"use strict";

	var XTERM = {
		css : { href : "https://cdn.jsdelivr.net/npm/@xterm/xterm@5.5.0/css/xterm.css", integrity : "sha384-8Xk9wy/gzEDUKrXtrmCFa2bBuK3BpjpDuL/p0SeKQX19Khl/M+lHOgD/CyYf7efP" },
		js  : { href : "https://cdn.jsdelivr.net/npm/@xterm/xterm@5.5.0/lib/xterm.js", integrity : "sha384-M169f14mRZOXm3hD/v2Ti0ThIT/RnAQagXA9nlE15yHAtrW19gdePJh/HaTzUOe/" }
	};
	var FONT = '"JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Consolas, "DejaVu Sans Mono", monospace';
	var FONT_SIZE = 14;
	var END_PAUSE = 1.6; // seconds shown after the last event before a loop restarts
	var TAIL = 0.8; // seconds added after the last event
	var SPEEDS = [ 0.5, 1, 2, 4 ];
	var THEME = {
		background : "#0b0f1a", foreground : "#dee2e6", cursor : "#00ff78", selectionBackground : "#292d3b",
		black : "#1b1d2b", red : "#e34e46", green : "#00ff78", yellow : "#fff500", blue : "#7aa2f7", magenta : "#bb9af7", cyan : "#00dbff", white : "#dee2e6",
		brightBlack : "#7a7f90", brightRed : "#ff7b72", brightGreen : "#7dffb1", brightYellow : "#ffd479", brightBlue : "#9ec5ff", brightMagenta : "#d2b4ff", brightCyan : "#7df0ff", brightWhite : "#ffffff"
	};

	var ICONS = {
		play    : '<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false"><path fill="currentColor" d="M8 5.5v13a1 1 0 0 0 1.5.86l10.4-6.5a1 1 0 0 0 0-1.72L9.5 4.64A1 1 0 0 0 8 5.5Z"/></svg>',
		pause   : '<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false"><path fill="currentColor" d="M7 4.5h3.5v15H7zM13.5 4.5H17v15h-3.5z"/></svg>',
		restart : '<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true" focusable="false"><path fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" d="M4 12a8 8 0 1 0 2.6-5.9M4 4v4.5h4.5"/></svg>'
	};

	var reduceMotion = window.matchMedia ? window.matchMedia( "(prefers-reduced-motion: reduce)" ) : { matches : false };
	var libPromise = null;

	function loadLib() {
		if ( window.Terminal ) { return Promise.resolve(); }
		if ( libPromise ) { return libPromise; }
		libPromise = new Promise( function ( resolve, reject ) {
			var css = document.createElement( "link" );
			css.rel = "stylesheet"; css.href = XTERM.css.href; css.integrity = XTERM.css.integrity; css.crossOrigin = "anonymous";
			document.head.appendChild( css );
			var js = document.createElement( "script" );
			js.src = XTERM.js.href; js.integrity = XTERM.js.integrity; js.crossOrigin = "anonymous";
			js.onload = function () { resolve(); };
			js.onerror = function () { libPromise = null; reject( new Error( "xterm.js did not load" ) ); };
			document.head.appendChild( js );
		} );
		return libPromise;
	}

	function loadFont() {
		if ( !document.fonts || !document.fonts.load ) { return Promise.resolve(); }
		var wait = new Promise( function ( resolve ) { setTimeout( resolve, 2500 ); } );
		var load = document.fonts.load( FONT_SIZE + 'px "JetBrains Mono"', "╭─█▁aA" ).catch( function () {} );
		return Promise.race( [ load, wait ] );
	}

	function parseCast( text ) {
		var lines = text.split( "\n" );
		var header = JSON.parse( lines[ 0 ] );
		var events = [];
		for ( var i = 1; i < lines.length; i++ ) {
			if ( !lines[ i ] ) { continue; }
			var ev = JSON.parse( lines[ i ] );
			if ( ev[ 1 ] === "o" ) { events.push( { t : ev[ 0 ], d : ev[ 2 ] } ); }
		}
		return { header : header, events : events };
	}

	function fmt( s ) {
		s = Math.max( 0, Math.floor( s ) );
		return Math.floor( s / 60 ) + ":" + ( "0" + ( s % 60 ) ).slice( -2 );
	}

	function el( tag, cls, html ) {
		var e = document.createElement( tag );
		if ( cls ) { e.className = cls; }
		if ( html ) { e.innerHTML = html; }
		return e;
	}

	function Replay( root ) {
		var self = this;
		this.root = root;
		this.frame = root.querySelector( ".replay__frame" );
		this.bar = root.querySelector( ".replay__bar" );
		this.url = root.dataset.cast;
		this.title = root.dataset.title || "terminal recording";
		this.autoplay = root.hasAttribute( "data-autoplay" ) && !reduceMotion.matches;
		this.loop = root.hasAttribute( "data-loop" );
		this.poster = parseFloat( root.dataset.poster || "0.5" );
		this.idleOverride = parseFloat( root.dataset.idle || "" );
		this.speed = parseFloat( root.dataset.speed || "1" ) || 1;
		this.cols = parseInt( root.dataset.cols || "80", 10 );
		this.rows = parseInt( root.dataset.rows || "24", 10 );
		this.events = [];
		this.total = 0;
		this.i = 0;
		this.pos = 0;
		this.playing = false;
		this.userPaused = false;
		this.visible = false;
		this.ready = false;
		this.loading = false;
		this.raf = 0;
		this.last = 0;
		this.endAt = 0;
		this.term = null;
		this.nat = null;

		this.frame.setAttribute( "tabindex", "0" );
		this.frame.setAttribute( "role", "group" );
		this.frame.setAttribute( "aria-label", "Terminal recording of " + this.title + ". Press space to play or pause." );
		this.buildUi();

		root.addEventListener( "keydown", function ( e ) { self.onKey( e ); } );

		if ( "IntersectionObserver" in window ) {
			// load a little before it is on screen
			var pre = new IntersectionObserver( function ( entries ) {
				if ( entries.some( function ( x ) { return x.isIntersecting; } ) ) { pre.disconnect(); self.load(); }
			}, { rootMargin : "400px 0px" } );
			pre.observe( root );
			// play only while it is on screen
			var vis = new IntersectionObserver( function ( entries ) {
				self.visible = entries.some( function ( x ) { return x.isIntersecting; } );
				self.onVisibility();
			}, { threshold : 0.25 } );
			vis.observe( root );
		} else {
			this.visible = true;
			this.load();
		}
		document.addEventListener( "visibilitychange", function () { self.onVisibility(); } );
		if ( reduceMotion.addEventListener ) {
			reduceMotion.addEventListener( "change", function () { if ( reduceMotion.matches ) { self.pause( true ); } } );
		}
	}

	Replay.prototype.buildUi = function () {
		var self = this;
		this.stage = el( "div", "replay__stage" );
		this.status = el( "div", "replay__status", "Recording loads when it comes into view" );
		this.overlay = el( "button", "replay__overlay", ICONS.play );
		this.overlay.type = "button";
		this.overlay.setAttribute( "aria-label", "Play " + this.title );
		this.overlay.addEventListener( "click", function () { self.toggle(); self.frame.focus( { preventScroll : true } ); } );
		this.frame.appendChild( this.stage );
		this.frame.appendChild( this.status );
		this.frame.appendChild( this.overlay );

		this.btnPlay = el( "button", "replay__btn", ICONS.play );
		this.btnPlay.type = "button";
		this.btnPlay.setAttribute( "aria-label", "Play" );
		this.btnPlay.addEventListener( "click", function () { self.toggle(); } );
		this.btnRestart = el( "button", "replay__btn", ICONS.restart );
		this.btnRestart.type = "button";
		this.btnRestart.setAttribute( "aria-label", "Restart" );
		this.btnRestart.addEventListener( "click", function () { self.restart(); } );
		this.range = el( "input", "replay__range" );
		this.range.type = "range"; this.range.min = "0"; this.range.max = "1000"; this.range.value = "0"; this.range.step = "1";
		this.range.setAttribute( "aria-label", "Seek" );
		this.range.addEventListener( "input", function () { self.seek( ( self.range.value / 1000 ) * self.total ); } );
		this.time = el( "span", "replay__time", "0:00 / 0:00" );
		var speedWrap = el( "label", "replay__speed" );
		speedWrap.appendChild( el( "span", "replay__sr", "Speed" ) );
		this.select = el( "select", "replay__select" );
		SPEEDS.forEach( function ( s ) {
			var o = el( "option" ); o.value = String( s ); o.textContent = s + "x"; if ( s === self.speed ) { o.selected = true; }
			self.select.appendChild( o );
		} );
		this.select.addEventListener( "change", function () { self.speed = parseFloat( self.select.value ); } );
		speedWrap.appendChild( this.select );
		this.live = el( "span", "replay__sr" );
		this.live.setAttribute( "aria-live", "polite" );

		[ this.btnPlay, this.btnRestart, this.range, this.time, speedWrap, this.live ].forEach( function ( n ) { self.bar.appendChild( n ); } );
		this.setControlsEnabled( false );
	};

	Replay.prototype.setControlsEnabled = function ( on ) {
		[ this.btnPlay, this.btnRestart, this.range, this.select, this.overlay ].forEach( function ( n ) { n.disabled = !on; } );
	};

	Replay.prototype.load = function () {
		var self = this;
		if ( this.loading || this.ready ) { return; }
		this.loading = true;
		this.root.classList.add( "is-loading" );
		this.status.textContent = "Loading recording";
		Promise.all( [
			fetch( this.url ).then( function ( r ) { if ( !r.ok ) { throw new Error( "HTTP " + r.status ); } return r.text(); } ),
			loadLib(),
			loadFont()
		] ).then( function ( res ) {
			self.setup( parseCast( res[ 0 ] ) );
		} ).catch( function ( err ) {
			self.loading = false;
			self.root.classList.remove( "is-loading" );
			self.root.classList.add( "is-error" );
			self.status.textContent = "The recording could not be loaded (" + err.message + ").";
		} );
	};

	Replay.prototype.setup = function ( cast ) {
		var self = this;
		var h = cast.header;
		this.cols = h.width || this.cols;
		this.rows = h.height || this.rows;
		var idle = !isNaN( this.idleOverride ) ? this.idleOverride : ( h.idle_time_limit || 1.5 );
		var at = 0, prev = 0;
		this.events = cast.events.map( function ( ev ) {
			at += Math.min( Math.max( ev.t - prev, 0 ), idle );
			prev = ev.t;
			return { at : at, d : ev.d };
		} );
		this.total = at + TAIL;

		this.term = new window.Terminal( {
			cols : this.cols, rows : this.rows, fontFamily : FONT, fontSize : FONT_SIZE, lineHeight : 1.0,
			disableStdin : true, cursorBlink : false, scrollback : 0, theme : THEME, allowProposedApi : false,
			customGlyphs : true, rescaleOverlappingGlyphs : true
		} );
		this.term.open( this.stage );
		var ta = this.stage.querySelector( ".xterm-helper-textarea" );
		if ( ta ) { ta.setAttribute( "tabindex", "-1" ); ta.setAttribute( "aria-hidden", "true" ); ta.readOnly = true; }
		this.stage.setAttribute( "aria-hidden", "true" );

		this.measure();
		if ( "ResizeObserver" in window ) {
			new ResizeObserver( function () { self.fit(); } ).observe( this.frame );
		} else {
			window.addEventListener( "resize", function () { self.fit(); } );
		}

		this.ready = true;
		this.loading = false;
		this.root.classList.remove( "is-loading" );
		this.root.classList.add( "is-ready" );
		this.status.textContent = "";
		this.status.hidden = true;
		this.setControlsEnabled( true );

		if ( this.autoplay ) {
			this.seek( 0 );
			if ( this.visible && !document.hidden ) { this.play(); } else { this.syncUi(); }
		} else {
			this.seek( Math.min( Math.max( this.poster, 0 ), 1 ) * this.total );
			if ( reduceMotion.matches && this.root.hasAttribute( "data-autoplay" ) ) {
				this.live.textContent = "Autoplay is off because your system asks for reduced motion.";
			}
		}
	};

	Replay.prototype.measure = function () {
		var screen = this.stage.querySelector( ".xterm-screen" );
		this.nat = { w : screen.offsetWidth, h : screen.offsetHeight };
		this.stage.style.width = this.nat.w + "px";
		this.stage.style.height = this.nat.h + "px";
		this.fit();
	};

	Replay.prototype.fit = function () {
		if ( !this.nat ) { return; }
		var pad = 12;
		var w = this.frame.clientWidth - pad * 2, h = this.frame.clientHeight - pad * 2;
		if ( w <= 0 || h <= 0 ) { return; }
		var s = Math.min( w / this.nat.w, h / this.nat.h );
		this.stage.style.transform = "translate(-50%, -50%) scale(" + s + ")";
	};

	// write the output up to a position (from the start when it moves backwards)
	Replay.prototype.seek = function ( t ) {
		if ( !this.ready ) { return; }
		t = Math.min( Math.max( t, 0 ), this.total );
		if ( t < this.pos || this.i === 0 && t === 0 ) {
			this.term.reset();
			this.term.write( "\u001b[?25l" );
			this.i = 0;
		}
		var buf = "";
		while ( this.i < this.events.length && this.events[ this.i ].at <= t ) { buf += this.events[ this.i++ ].d; }
		if ( buf ) { this.term.write( buf ); }
		this.pos = t;
		this.endAt = 0;
		this.syncUi();
	};

	Replay.prototype.syncUi = function () {
		this.range.value = String( this.total ? Math.round( ( this.pos / this.total ) * 1000 ) : 0 );
		var text = fmt( this.pos ) + " / " + fmt( this.total );
		this.time.textContent = text;
		this.range.setAttribute( "aria-valuetext", text );
		var label = this.playing ? "Pause" : "Play";
		this.btnPlay.innerHTML = this.playing ? ICONS.pause : ICONS.play;
		this.btnPlay.setAttribute( "aria-label", label );
		this.overlay.hidden = this.playing || !this.ready || ( this.started && this.pos < this.total );
		this.root.classList.toggle( "is-playing", this.playing );
	};

	Replay.prototype.tick = function ( now ) {
		var self = this;
		if ( !this.playing ) { return; }
		var dt = Math.min( ( now - this.last ) / 1000, 0.25 ) * this.speed;
		this.last = now;
		if ( this.endAt ) {
			this.endAt -= dt;
			if ( this.endAt <= 0 ) {
				if ( this.loop ) { this.seek( 0 ); this.last = now; } else { this.pause( false ); return; }
			}
		} else {
			this.seek( Math.min( this.pos + dt, this.total ) );
			if ( this.pos >= this.total ) {
				if ( this.loop ) { this.endAt = END_PAUSE; } else { this.pause( false ); this.live.textContent = "Finished"; return; }
			}
		}
		this.raf = requestAnimationFrame( function ( n ) { self.tick( n ); } );
	};

	Replay.prototype.play = function () {
		var self = this;
		if ( !this.ready || this.playing ) { return; }
		if ( this.pos >= this.total ) { this.seek( 0 ); }
		this.playing = true;
		this.started = true;
		this.userPaused = false;
		this.last = performance.now();
		this.syncUi();
		this.raf = requestAnimationFrame( function ( n ) { self.tick( n ); } );
	};

	Replay.prototype.pause = function ( byUser ) {
		this.playing = false;
		if ( byUser ) { this.userPaused = true; }
		cancelAnimationFrame( this.raf );
		this.syncUi();
	};

	Replay.prototype.toggle = function () {
		if ( this.playing ) { this.pause( true ); this.live.textContent = "Paused"; } else { this.play(); this.live.textContent = "Playing"; }
	};

	Replay.prototype.restart = function () {
		if ( !this.ready ) { return; }
		this.seek( 0 );
		this.play();
	};

	// an autoplay player pauses while it is off screen or the tab is hidden, and resumes unless the visitor paused it
	Replay.prototype.onVisibility = function () {
		if ( !this.ready ) { return; }
		var show = this.visible && !document.hidden;
		if ( !show && this.playing ) { this.pause( false ); this.resumeOnShow = true; }
		else if ( show && this.resumeOnShow && !this.userPaused && !reduceMotion.matches ) { this.resumeOnShow = false; this.play(); }
		else if ( show && this.autoplay && !this.userPaused && !this.playing && !this.started ) { this.started = true; this.play(); }
	};

	Replay.prototype.onKey = function ( e ) {
		var t = e.target, tag = t && t.tagName;
		if ( e.ctrlKey || e.metaKey || e.altKey ) { return; }
		if ( tag === "SELECT" || tag === "INPUT" ) { return; }
		if ( ( e.key === " " || e.key === "Enter" ) && tag === "BUTTON" ) { return; }
		if ( e.key === " " || e.key === "k" || e.key === "K" ) { e.preventDefault(); this.toggle(); }
		else if ( e.key === "ArrowLeft" ) { e.preventDefault(); this.seek( this.pos - 5 ); }
		else if ( e.key === "ArrowRight" ) { e.preventDefault(); this.seek( this.pos + 5 ); }
		else if ( e.key === "r" || e.key === "R" ) { e.preventDefault(); this.restart(); }
	};

	function init() {
		var all = document.querySelectorAll( "[data-replay]" );
		var players = [];
		for ( var i = 0; i < all.length; i++ ) {
			if ( !all[ i ].__replay ) { all[ i ].__replay = new Replay( all[ i ] ); players.push( all[ i ].__replay ); }
		}
		return players;
	}

	window.BxTuiReplay = { init : init, Replay : Replay };
	if ( document.readyState === "loading" ) { document.addEventListener( "DOMContentLoaded", init ); } else { init(); }
} )();

;