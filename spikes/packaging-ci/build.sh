#!/usr/bin/env bash
# Spike D: package a bx-tui app with jpackage and a Liberica JDK Lite 21 runtime. Run from CI, one STEP per call:
#   build.sh tools|lite|stage|app-image|archive|deb|rpm|appimage|extras-linux|msi|exe|noconsole|dmg|pkg|pkg-link|summary
# Everything is relative to the repository root. Outputs: spike-work/ (scratch), spike-dist/ (uploaded).
set -euo pipefail
cd "$( dirname "${BASH_SOURCE[0]}" )/../.."
SP=spikes/packaging-ci
W=spike-work
D=spike-dist
APPV=1.0.0
mkdir -p "$W" "$D"
export MSYS2_ARG_CONV_EXCL='*'

case "$RUNNER_OS" in
	Linux) OSN=linux; PT=tar.gz;;
	macOS) OSN=macos; PT=tar.gz;;
	Windows) OSN=windows; PT=zip;;
esac
case "$RUNNER_ARCH" in
	X64) LARCH=x86; JARCH=x64 ;;
	ARM64) LARCH=arm; JARCH=arm64 ;;
esac
LEG="$OSN-$JARCH"

now() { date +%s; }
native() { if [ "$OSN" = windows ]; then cygpath -am "$1"; else ( cd "$( dirname "$1" )" && echo "$PWD/$( basename "$1" )" ); fi; }
sz() { wc -c < "$1" | tr -d ' '; }
dirkb() { du -sk "$1" | cut -f1; }
rec_size() { printf '%s\t%s\t%s\n' "$1" "$2" "$3" >> "$D/sizes.tsv"; }

# timed NAME cmd...: appends name, seconds, exit code to times.tsv and returns the exit code
timed() {
	local n=$1 t0 rc=0
	shift
	t0=$( now )
	"$@" || rc=$?
	printf '%s\t%s\t%s\n' "$n" "$(( $( now ) - t0 ))" "$rc" >> "$D/times.tsv"
	return $rc
}

# run_to SECONDS cmd...: kill the command after SECONDS (macOS has no timeout)
run_to() {
	local s=$1
	shift
	if command -v timeout > /dev/null; then timeout "$s" "$@"
	elif command -v gtimeout > /dev/null; then gtimeout "$s" "$@"
	else perl -e 'alarm shift; exec @ARGV' "$s" "$@"; fi
}

launcher() {
	case "$OSN" in
		linux) echo "$1/demo/bin/demo" ;;
		macos) echo "$1/demo.app/Contents/MacOS/demo" ;;
		windows) echo "$1/demo/demo.exe" ;;
	esac
}

# verify LABEL cmd...: run the packaged app headless (memory engine, no terminal) and demand a frame, then print where Java lives
verify() {
	local label=$1 rc=0 t0 out info
	shift
	out="$D/verify-$label.log"
	info="$D/verify-$label-info.log"
	t0=$( now )
	# a fresh user: the per-user BoxLang home of the app is made again by this run
	rm -rf "$HOME/.local/share/demo" "$HOME/Library/Application Support/demo"
	[ -n "${LOCALAPPDATA:-}" ] && rm -rf "$( cygpath -u "$LOCALAPPDATA" )/demo"
	echo "== verify $label: $*"
	BXTUI_ENGINE=memory run_to 240 "$@" < /dev/null > "$out" 2>&1 || rc=$?
	head -c 3000 "$out"
	echo "-- exit code $rc"
	DEMO_INFO=1 run_to 240 "$@" < /dev/null > "$info" 2>&1 || true
	cat "$info"
	if [ $rc -eq 0 ] && grep -q "Goal" "$out" && grep -q "java.vendor=BellSoft" "$info"; then
		printf '%s\tOK\t%s\n' "$label" "$(( $( now ) - t0 ))" >> "$D/results.tsv"
		echo "VERIFY OK $label"
	else
		printf '%s\tFAIL\t%s\n' "$label" "$(( $( now ) - t0 ))" >> "$D/results.tsv"
		echo "VERIFY FAILED $label (exit $rc, frame with Goal, BellSoft vendor all required)"
		return 1
	fi
}

# pty_smoke LABEL launcher: soft check, real pseudo-terminal, the real (tambo) engine, press q after 25 s. Never fails the step.
pty_smoke() {
	local label=$1 l=$2 out="$D/pty-$1.log" rc=0
	echo "== pty smoke $label"
	if [ "$OSN" = linux ]; then
		( sleep 25; printf 'q' ) | run_to 120 script -qefc "stty rows 40 cols 120; exec $l" /dev/null > "$out" 2>&1 || rc=$?
	else
		( sleep 25; printf 'q' ) | run_to 120 script -q /dev/null sh -c "stty rows 40 cols 120; exec $l" > "$out" 2>&1 || rc=$?
	fi
	head -c 1500 "$out" | cat -v | head -40
	if [ $rc -eq 0 ] && grep -q "Goal" "$out"; then
		printf '%s\tPTY-OK\t0\n' "$label" >> "$D/results.tsv"
	else
		printf '%s\tPTY-FAIL(rc=%s)\t0\n' "$label" "$rc" >> "$D/results.tsv"
	fi
}

lite_home() { cat "$W/lite.home"; }

# ---------------------------------------------------------------------------------------------------------------
# Experiment for the Windows leg named *-jlinefix: the bx-tui jar relocates org.jline, which breaks the JNI natives of JLine
# (UnsatisfiedLinkError in Kernel32.init: the JNI symbol names carry the original class name). Do not relocate org.jline.nativ.
step_patch-jline() {
	sed -i "s|relocate 'org.jline', 'ortus.boxlang.modules.tui.shaded.org.jline'|relocate( 'org.jline', 'ortus.boxlang.modules.tui.shaded.org.jline' ) { exclude 'org.jline.nativ.**' }|" build.gradle
	git diff build.gradle
}

step_tools() {
	java -version 2>&1
	echo "JAVA_HOME=${JAVA_HOME:-}"
	command -v jpackage && jpackage --version
	command -v jlink || true
	case "$OSN" in
		windows) command -v candle || echo "WiX candle not on PATH"; ls "/c/Program Files (x86)" | grep -i wix || echo "no WiX folder in Program Files (x86)" ;;
		linux) command -v dpkg-deb fakeroot rpmbuild docker || true ;;
		macos) sw_vers; command -v hdiutil pkgbuild productbuild || true ;;
	esac
}

step_lite() {
	local url json name
	url="https://api.bell-sw.com/v1/liberica/releases?version-feature=21&bundle-type=jdk-lite&os=$OSN&arch=$LARCH&bitness=64&package-type=$PT&output=json"
	echo "$url"
	curl -fsSL --retry 5 --retry-all-errors "$url" -o "$W/lite.json"
	json=$( jq -c '[.[] | select(.GA == true)] | sort_by([.interimVersion, .updateVersion, .patchVersion, .buildVersion]) | last' "$W/lite.json" | tr -d '\r' )
	echo "$json"
	url=$( echo "$json" | jq -r .downloadUrl | tr -d '\r' )
	name=$( echo "$json" | jq -r .filename | tr -d '\r' )
	rm -rf "$W/lite" && mkdir -p "$W/lite"
	timed lite-download curl -fL --retry 5 --retry-all-errors -o "$W/$name" "$url"
	echo "liberica lite archive: $name $( sz "$W/$name" ) bytes, sha1 expected $( echo "$json" | jq -r .sha1 | tr -d '\r' )"
	if command -v sha1sum > /dev/null; then sha1sum "$W/$name"; else shasum -a 1 "$W/$name"; fi
	rec_size "liberica-lite-download-$name" "$( sz "$W/$name" )" file
	if [ "$PT" = zip ]; then 7z x -y "-o$W/lite" "$W/$name" > /dev/null; else tar xzf "$W/$name" -C "$W/lite"; fi
	dirname "$( find "$W/lite" -maxdepth 5 -name release -type f | head -1 )" > "$W/lite.home"
	local L; L=$( lite_home )
	echo "lite home: $L"
	ls "$L" "$L/bin"
	cat "$L/release"
	"$L/bin/java" -version 2>&1
	echo "-- lite has jpackage: $( ls "$L/bin" | grep -c '^jpackage' ), jlink: $( ls "$L/bin" | grep -c '^jlink' )"
	"$L/bin/java" --list-modules | wc -l | sed 's/^/lite module count: /'
	java --list-modules | wc -l | sed 's/^/full jdk (jpackage host) module count: /'
	rec_size "liberica-lite-unpacked-kb" "$( dirkb "$L" )" dir
}

step_stage() {
	local jar jarname genhome
	jar=$( ls src/test/resources/libs/boxlang-*.jar | head -1 )
	jarname=$( basename "$jar" )
	echo "$jar" "$( sz "$jar" )"
	rm -rf "$W/input" "$W/content" "$W/gen" "$W/genhome"
	mkdir -p "$W/input" "$W/content/bxhome/modules" "$W/gen" "$W/genhome/modules"
	cp "$jar" "$W/input/"
	mkdir -p "$W/classes"
	javac --release 21 -cp "$jar" -d "$W/classes" "$SP/DemoMain.java"
	jar --create --file "$W/input/demo-launcher.jar" -C "$W/classes" .
	cp -R build/module "$W/content/bxhome/modules/bxtui"
	cp -R build/module "$W/genhome/modules/bxtui"
	genhome=$( native "$W/genhome" )
	# the app is made by the CLI of the module, the way a user would
	( cd "$W/gen" && BOXLANG_HOME="$genhome" java -cp "../input/$jarname" ortus.boxlang.runtime.BoxRunner module:bxtui new demo --template=counter --yes )
	mv "$W/gen/demo" "$W/content/demo-app"
	cp "$SP/main.bxs" "$W/content/demo-app/main.bxs"
	echo "$jarname" > "$W/jarname"
	rec_size "boxlang-runtime-jar" "$( sz "$jar" )" file
	rec_size "bx-tui-module-kb" "$( dirkb build/module )" dir
	find "$W/content" -maxdepth 3 | head -40
}

JP_COMMON() {
	local L
	L=$( lite_home )
	JPARGS=( --name demo --app-version "$APPV" --vendor "Ortus Solutions" --description "bx-tui demo app, packaging spike"
		--input "$W/input" --main-jar demo-launcher.jar --main-class DemoMain
		--java-options "-Ddemo.appdir=\$APPDIR" --java-options "-Dfile.encoding=UTF-8" --java-options "--enable-native-access=ALL-UNNAMED"
		--app-content "$W/content" --runtime-image "$L" )
}

jp() {
	local type=$1
	shift
	JP_COMMON
	echo "jpackage --type $type ${JPARGS[*]} $*"
	jpackage --type "$type" "${JPARGS[@]}" "$@"
}

step_app-image() {
	local extra=()
	rm -rf "$W/out-app-image"
	[ "$OSN" = windows ] && extra=( --win-console )
	[ "$OSN" = macos ] && extra=( --mac-package-identifier io.boxlang.bxtui.demo --mac-package-name demo )
	timed jpackage-app-image jp app-image --dest "$W/out-app-image" ${extra[@]+"${extra[@]}"}
	find "$W/out-app-image" -maxdepth 3 | head -40
	echo "---- launcher config"
	cat "$W/out-app-image"/demo/lib/app/demo.cfg "$W/out-app-image"/demo/app/demo.cfg "$W/out-app-image"/demo.app/Contents/app/demo.cfg 2>/dev/null || true
	rec_size "app-image-kb" "$( dirkb "$W/out-app-image" )" dir
	verify app-image "$( launcher "$W/out-app-image" )"
	if [ "$OSN" != windows ]; then pty_smoke "app-image-$LEG" "$( launcher "$W/out-app-image" )"; fi
}

step_archive() {
	local a
	rm -rf "$W/x-archive" && mkdir -p "$W/x-archive"
	if [ "$OSN" = windows ]; then
		a="$D/demo-$LEG.zip"
		timed archive 7z a -tzip -bd "$a" "./$W/out-app-image/demo"
		7z x -y -bd "-o$W/x-archive" "$a" > /dev/null
	else
		a="$D/demo-$LEG.tar.gz"
		if [ "$OSN" = macos ]; then timed archive tar czf "$a" -C "$W/out-app-image" demo.app; else timed archive tar czf "$a" -C "$W/out-app-image" demo; fi
		tar xzf "$a" -C "$W/x-archive"
	fi
	rec_size "archive-$( basename "$a" )" "$( sz "$a" )" file
	verify archive-extracted "$( launcher "$W/x-archive" )"
}

# ---- Linux
step_deb() {
	# the stock jpackage deb, without --linux-shortcut (with it the postinst runs xdg-desktop-menu, which fails on a runner without a desktop: see REPORT)
	local rc=0
	rm -rf "$W/out-deb"
	command -v fakeroot > /dev/null || sudo apt-get install -y fakeroot
	timed jpackage-deb jp deb --dest "$W/out-deb" --linux-package-name demo --linux-deb-maintainer "spike@example.invalid" --linux-app-category utils
	cp "$W/out-deb"/demo_*.deb "$D/demo-stock-$LEG.deb"
	rec_size "deb-stock-$( basename "$W"/out-deb/*.deb )" "$( sz "$W"/out-deb/*.deb )" file
	dpkg-deb -I "$W"/out-deb/*.deb | head -30
	sudo apt-get install -y "./$( ls "$W"/out-deb/*.deb )" || rc=$?
	if [ $rc -eq 0 ]; then
		ls -la /opt/demo /opt/demo/bin
		verify deb-stock-installed /opt/demo/bin/demo
	else
		printf 'deb-stock-installed\tFAIL(install rc=%s)\t0\n' "$rc" >> "$D/results.tsv"
		echo "STOCK DEB DID NOT INSTALL (rc=$rc), see the dpkg output above"
	fi
	sudo dpkg --remove --force-remove-reinstreq demo || true
	sudo dpkg --purge --force-all demo || true
}

step_rpm() {
	rm -rf "$W/out-rpm"
	command -v rpmbuild > /dev/null || sudo apt-get install -y rpm
	timed jpackage-rpm jp rpm --dest "$W/out-rpm" --linux-package-name demo --linux-rpm-license-type Apache-2.0 --linux-app-category utils
	cp "$W/out-rpm"/*.rpm "$D/"
	rec_size "rpm-$( basename "$W"/out-rpm/*.rpm )" "$( sz "$W"/out-rpm/*.rpm )" file
	rpm -qpi "$W"/out-rpm/*.rpm | head -20 || true
	# a real RPM distro: Fedora in a container, installed with dnf and run as a normal user
	docker_verify rpm-fedora fedora:latest "dnf install -y /pk/demo-*.rpm > /dev/null" "$PWD/$W/out-rpm"
}

# docker_verify LABEL IMAGE INSTALL_CMD PKG_DIR [RUN_CMD]: mount PKG_DIR at /pk, install as root, run as the normal user 4242
docker_verify() {
	local label=$1 image=$2 inst=$3 dir=$4 run=${5:-/opt/demo/bin/demo} out="$D/verify-$1.log" rc=0 t0 cid
	t0=$( now )
	echo "== docker verify $label on $image"
	cid=$( docker run -d -v "$dir:/pk:ro" "$image" sleep 900 )
	{
		docker exec "$cid" bash -c "$inst" || rc=$?
		if [ $rc -eq 0 ]; then
			docker exec -u 4242:4242 -e HOME=/tmp -e BXTUI_ENGINE=memory "$cid" bash -c "$run < /dev/null" || rc=$?
			echo "--- info (exit $rc)"
			docker exec -u 4242:4242 -e HOME=/tmp -e DEMO_INFO=1 "$cid" bash -c "$run < /dev/null" || true
		fi
	} > "$out" 2>&1
	docker rm -f "$cid" > /dev/null
	head -c 3500 "$out"
	if [ $rc -eq 0 ] && grep -q Goal "$out" && grep -q java.vendor=BellSoft "$out"; then
		printf '%s\tOK\t%s\n' "$label" "$(( $( now ) - t0 ))" >> "$D/results.tsv"
	else
		printf '%s\tFAIL(rc=%s)\t%s\n' "$label" "$rc" "$(( $( now ) - t0 ))" >> "$D/results.tsv"
		return 1
	fi
}

step_appimage() {
	local ad="$W/AppDir" tool arch ai
	rm -rf "$ad" && mkdir -p "$ad"
	cp -R "$W/out-app-image/demo" "$ad/demo"
	cat > "$ad/AppRun" <<'RUN'
#!/bin/sh
HERE="$( dirname "$( readlink -f "$0" )" )"
exec "$HERE/demo/bin/demo" "$@"
RUN
	chmod +x "$ad/AppRun"
	cat > "$ad/demo.desktop" <<'DESK'
[Desktop Entry]
Type=Application
Name=demo
Exec=demo
Icon=demo
Categories=Utility;
Terminal=true
DESK
	# a 1x1 png is enough for appimagetool
	printf 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR4nGNgYGD4DwABBAEAHnOcQAAAAABJRU5ErkJggg==' | base64 -d > "$ad/demo.png"
	arch=x86_64
	[ "$JARCH" = arm64 ] && arch=aarch64
	tool="$W/appimagetool"
	curl -fL --retry 5 --retry-all-errors -o "$tool" "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-$arch.AppImage"
	chmod +x "$tool"
	ai="$D/demo-$arch.AppImage"
	ARCH=$arch timed appimage "$tool" --appimage-extract-and-run "$ad" "$ai"
	rec_size "appimage-$( basename "$ai" )" "$( sz "$ai" )" file
	APPIMAGE_EXTRACT_AND_RUN=1 verify appimage "./$ai"
}

step_extras-linux() {
	# What an Arch Linux user would do with the tar.gz or the AppImage, tried in a real Arch container (x86_64 only)
	if [ "$JARCH" = x64 ]; then
		mkdir -p "$W/arch-pk" && cp "$D"/demo-linux-x64.tar.gz "$W/arch-pk/" && cp "$D"/demo-x86_64.AppImage "$W/arch-pk/"
		docker_verify arch-tar.gz archlinux:latest "mkdir -p /opt && tar xzf /pk/demo-linux-x64.tar.gz -C /opt" "$PWD/$W/arch-pk"
		docker_verify arch-appimage archlinux:latest "cp /pk/demo-x86_64.AppImage /opt/demo.AppImage && chmod +x /opt/demo.AppImage" "$PWD/$W/arch-pk" "env APPIMAGE_EXTRACT_AND_RUN=1 /opt/demo.AppImage"
	else
		echo "no official archlinux arm64 container image, skipped"
	fi
}

step_pathlink-deb() {
	# a deb for a terminal app: a custom postinst and prerm in --resource-dir replace the desktop integration and link /usr/bin/demo
	local rd="$W/res-deb"
	rm -rf "$rd" "$W/out-deb2" && mkdir -p "$rd"
	printf '#!/bin/sh\nset -e\nln -sf /opt/demo/bin/demo /usr/bin/demo\n' > "$rd/postinst"
	printf '#!/bin/sh\nset -e\nrm -f /usr/bin/demo\n' > "$rd/prerm"
	chmod +x "$rd/postinst" "$rd/prerm"
	timed jpackage-deb-custom jp deb --dest "$W/out-deb2" --resource-dir "$rd" --linux-package-name demo --linux-deb-maintainer "spike@example.invalid" --linux-app-category utils
	cp "$W/out-deb2"/demo_*.deb "$D/demo-$LEG.deb"
	rec_size "deb-custom-$( basename "$W"/out-deb2/*.deb )" "$( sz "$W"/out-deb2/*.deb )" file
	sudo apt-get install -y "./$( ls "$W"/out-deb2/*.deb )"
	ls -la /usr/bin/demo /opt/demo/bin
	echo "run as: $( id -un )"
	verify deb-custom-opt-demo-bin-demo /opt/demo/bin/demo
	verify deb-custom-usr-bin-demo demo
	rec_size "deb-installed-kb" "$( dirkb /opt/demo )" dir
	sudo apt-get remove -y demo
	test ! -e /usr/bin/demo && echo "prerm removed the link"
}

step_host-run() {
	# diagnostic: the same app on the plain JDK of the runner, no packaging. Tells a packaging problem from a module problem.
	local jar
	jar=$( ls src/test/resources/libs/boxlang-*.jar | head -1 )
	# own copy of the home: running BoxLang writes a class cache into it, and that must not end up in the package
	rm -rf "$W/hostrun-home" && cp -R "$W/content/bxhome" "$W/hostrun-home"
	if [ "$OSN" = windows ]; then
		echo "-- jlinenative entries in the module jars"
		for j in build/module/libs/*.jar; do jar tf "$j" | grep -i "windows.*dll\|nativ/Kernel32" | sed "s|^|$j: |"; done | head -20
		echo "-- probe"
		java -cp "build/module/libs/*" "$SP/Probe.java" || true
	fi
	verify host-java-run java -cp "$jar" ortus.boxlang.runtime.BoxRunner --bx-home "$( native "$W/hostrun-home" )" "$W/content/demo-app/main.bxs" || true
}

# ---- Windows
wix_path() {
	for d in "/c/Program Files (x86)/WiX Toolset v3.14/bin" "/c/Program Files (x86)/WiX Toolset v3.11/bin"; do
		[ -d "$d" ] && export PATH="$PATH:$d"
	done
	return 0
}
ensure_wix() {
	wix_path
	if ! command -v candle > /dev/null; then
		echo "WiX not found, installing with choco"
		choco install wixtoolset -y --no-progress || true
		wix_path
	fi
	command -v candle || { echo "WiX candle still missing"; return 1; }
}
# winrun EXE COMMA_SEPARATED_ARGS: start a Windows program and wait for it (msiexec is a GUI program: bash would not wait)
winrun() {
	powershell -NoProfile -Command "\$p = Start-Process -FilePath '$1' -ArgumentList '$2'.Split(',') -Wait -PassThru; Write-Host \"exit code: \$(\$p.ExitCode)\"; exit \$p.ExitCode"
}
step_msi() {
	rm -rf "$W/out-msi"
	ensure_wix
	timed jpackage-msi jp msi --dest "$W/out-msi" --win-console --win-menu
	cp "$W/out-msi"/*.msi "$D/"
	rec_size "msi-$( basename "$W"/out-msi/*.msi )" "$( sz "$W"/out-msi/*.msi )" file
	winrun msiexec.exe "/i,$( cygpath -w "$PWD/$W/out-msi/demo-$APPV.msi" ),/qn,/l*v,$( cygpath -w "$PWD/$D/msi-install.log" )"
	ls -la "/c/Program Files/demo" || true
	local rc=0
	verify msi-installed "/c/Program Files/demo/demo.exe" || rc=$?
	rec_size "msi-installed-kb" "$( dirkb "/c/Program Files/demo" )" dir || true
	winrun msiexec.exe "/x,$( cygpath -w "$PWD/$W/out-msi/demo-$APPV.msi" ),/qn" || true
	ls "/c/Program Files/demo" 2>&1 | head -3 || true
	return $rc
}
step_exe() {
	rm -rf "$W/out-exe"
	ensure_wix
	timed jpackage-exe jp exe --dest "$W/out-exe" --win-console --win-menu
	cp "$W/out-exe"/*.exe "$D/"
	rec_size "exe-$( basename "$W"/out-exe/*.exe )" "$( sz "$W"/out-exe/*.exe )" file
	winrun "$( cygpath -w "$PWD/$W/out-exe/demo-$APPV.exe" )" "/quiet,/log,$( cygpath -w "$PWD/$D/exe-install.log" )"
	ls -la "/c/Program Files/demo" || true
	verify exe-installed "/c/Program Files/demo/demo.exe"
}
step_noconsole() {
	# the default jpackage launcher on Windows is a GUI program: what does a terminal app see?
	rm -rf "$W/out-noconsole"
	timed jpackage-noconsole jp app-image --dest "$W/out-noconsole"
	verify noconsole-app-image "$( launcher "$W/out-noconsole" )" || echo "EXPECTED INTERESTING: GUI launcher result recorded above"
}

# ---- macOS
step_dmg() {
	rm -rf "$W/out-dmg"
	timed jpackage-dmg jp dmg --dest "$W/out-dmg" --mac-package-identifier io.boxlang.bxtui.demo --mac-package-name demo
	cp "$W/out-dmg"/*.dmg "$D/"
	rec_size "dmg-$( basename "$W"/out-dmg/*.dmg )" "$( sz "$W"/out-dmg/*.dmg )" file
	hdiutil attach -nobrowse -readonly -mountpoint /tmp/demo-dmg "$W/out-dmg/demo-$APPV.dmg"
	ls -la /tmp/demo-dmg
	verify dmg-mounted /tmp/demo-dmg/demo.app/Contents/MacOS/demo
	hdiutil detach /tmp/demo-dmg
}
step_pkg() {
	rm -rf "$W/out-pkg"
	timed jpackage-pkg jp pkg --dest "$W/out-pkg" --mac-package-identifier io.boxlang.bxtui.demo --mac-package-name demo
	cp "$W/out-pkg"/*.pkg "$D/"
	rec_size "pkg-$( basename "$W"/out-pkg/*.pkg )" "$( sz "$W"/out-pkg/*.pkg )" file
	sudo installer -pkg "$W/out-pkg/demo-$APPV.pkg" -target /
	ls -la /Applications/demo.app/Contents/MacOS
	verify pkg-installed /Applications/demo.app/Contents/MacOS/demo
}
step_pkg-link() {
	# our own pkg: the app lands in /usr/local/lib and a postinstall script links /usr/local/bin/demo
	local r="$W/pkgroot" s="$W/pkgscripts"
	rm -rf "$r" "$s" && mkdir -p "$r/usr/local/lib" "$s"
	cp -R "$W/out-app-image/demo.app" "$r/usr/local/lib/demo.app"
	# a wrapper script in /usr/local/bin/demo, and a plain symlink /usr/local/bin/demo-link to compare (a symlinked jpackage launcher printed nothing and exited 0)
	cat > "$s/postinstall" <<'POST'
#!/bin/sh
mkdir -p /usr/local/bin
printf '#!/bin/sh\nexec /usr/local/lib/demo.app/Contents/MacOS/demo "$@"\n' > /usr/local/bin/demo
chmod 755 /usr/local/bin/demo
ln -sf /usr/local/lib/demo.app/Contents/MacOS/demo /usr/local/bin/demo-link
exit 0
POST
	chmod +x "$s/postinstall"
	# a .app in the payload is a relocatable bundle: installer would move it onto the demo.app of the other pkg in /Applications. Pin it.
	pkgbuild --analyze --root "$r" "$W/components.plist"
	local n i
	n=$( grep -c RootRelativeBundlePath "$W/components.plist" )
	for (( i = 0; i < n; i++ )); do { /usr/libexec/PlistBuddy -c "Set :$i:BundleIsRelocatable false" "$W/components.plist" || /usr/libexec/PlistBuddy -c "Add :$i:BundleIsRelocatable bool false" "$W/components.plist"; }; done
	timed pkgbuild-link pkgbuild --root "$r" --component-plist "$W/components.plist" --identifier io.boxlang.bxtui.demo.cli --version "$APPV" --scripts "$s" "$D/demo-cli-$LEG.pkg"
	rec_size "pkg-link-demo-cli-$LEG.pkg" "$( sz "$D/demo-cli-$LEG.pkg" )" file
	sudo installer -pkg "$D/demo-cli-$LEG.pkg" -target /
	ls -la /usr/local/lib/demo.app/Contents/MacOS /usr/local/bin/demo /usr/local/bin/demo-link
	cat /usr/local/bin/demo
	verify pkg-link-wrapper-usr-local-bin-demo /usr/local/bin/demo
	verify pkg-link-symlink-usr-local-bin-demo-link /usr/local/bin/demo-link || echo "symlinked launcher failed, recorded"
}

step_summary() {
	local f="$D/leg-summary.md"
	{
		echo "## $LEG"
		echo
		echo "| check | result | seconds |"
		echo "|---|---|---|"
		[ -f "$D/results.tsv" ] && awk -F'\t' '{printf "| %s | %s | %s |\n", $1, $2, $3}' "$D/results.tsv"
		echo
		echo "| build step | seconds | exit |"
		echo "|---|---|---|"
		[ -f "$D/times.tsv" ] && awk -F'\t' '{printf "| %s | %s | %s |\n", $1, $2, $3}' "$D/times.tsv"
		echo
		echo "| artifact | size | kind |"
		echo "|---|---|---|"
		[ -f "$D/sizes.tsv" ] && awk -F'\t' '{u = ($3 == "dir") ? "KB (dir)" : "bytes"; printf "| %s | %s %s |  |\n", $1, $2, u}' "$D/sizes.tsv"
	} > "$f"
	cat "$f"
	[ -n "${GITHUB_STEP_SUMMARY:-}" ] && cat "$f" >> "$GITHUB_STEP_SUMMARY" || true
}

"step_$1"
