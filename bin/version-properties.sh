#!/bin/bash
#
# version-properties: write and check the version file of the module, like BoxLang does. See docs/reference/version-files.md.
#
#   bin/version-properties.sh generate snapshot|latest OUTDIR [MATCHBOX_PROPERTIES]
#       writes OUTDIR/version-snapshot.properties or OUTDIR/version-latest.properties
#   bin/version-properties.sh check snapshot|latest FILE
#       fails unless FILE has the right keys and the version of gradle.properties
#
# Keys, one per line (java .properties):
#   version    the module version of gradle.properties; the snapshot channel replaces any suffix with -snapshot,
#              like the build does on development
#   buildDate  UTC, yyyy-MM-dd HH:mm:ss
#   matchbox   the MatchBox build the module was verified against: the `version` of the version-snapshot.properties
#              that MatchBox publishes with its snapshot release (the file MATCHBOX_PROPERTIES). Left out when
#              MATCHBOX_PROPERTIES is not given or has no version: nothing is guessed
#   boxlang    boxlangVersion of gradle.properties, with the same snapshot rule
# Run it from anywhere; it reads gradle.properties of this repository (GRADLE_PROPERTIES overrides the path).

set -eu
cd "$( dirname "${BASH_SOURCE[0]}" )/.."
GRADLE_PROPERTIES="${GRADLE_PROPERTIES:-gradle.properties}"

usage() {
	echo "usage: $0 generate snapshot|latest OUTDIR [MATCHBOX_PROPERTIES] | $0 check snapshot|latest FILE" >&2
	exit 2
}

# prop FILE KEY: the value of KEY in a .properties file (first match, empty when missing)
prop() {
	grep -E "^$2=" "$1" | head -n 1 | cut -d= -f2- | tr -d '\r' || true
}

# channel_version CHANNEL VERSION
channel_version() {
	if [ "$1" = snapshot ]; then
		echo "${2%%-*}-snapshot"
	else
		echo "$2"
	fi
}

MODE="${1:-}"
CHANNEL="${2:-}"
[ "$CHANNEL" = snapshot ] || [ "$CHANNEL" = latest ] || usage

case "$MODE" in
	generate)
		OUTDIR="${3:-}"
		[ -n "$OUTDIR" ] || usage
		MATCHBOX_PROPERTIES="${4:-}"
		VERSION="$( channel_version "$CHANNEL" "$( prop "$GRADLE_PROPERTIES" version )" )"
		BOXLANG="$( channel_version "$CHANNEL" "$( prop "$GRADLE_PROPERTIES" boxlangVersion )" )"
		[ "$VERSION" != "-snapshot" ] && [ -n "$VERSION" ] || { echo "no version in $GRADLE_PROPERTIES" >&2; exit 1; }
		MATCHBOX=""
		if [ -n "$MATCHBOX_PROPERTIES" ] && [ -f "$MATCHBOX_PROPERTIES" ]; then
			MATCHBOX="$( prop "$MATCHBOX_PROPERTIES" version )"
		fi
		mkdir -p "$OUTDIR"
		OUT="$OUTDIR/version-$CHANNEL.properties"
		{
			echo "version=$VERSION"
			echo "buildDate=$( date -u '+%Y-%m-%d %H:%M:%S' )"
			[ -z "$MATCHBOX" ] || echo "matchbox=$MATCHBOX"
			[ "$BOXLANG" = "-snapshot" ] || echo "boxlang=$BOXLANG"
		} > "$OUT"
		echo "wrote $OUT"
		cat "$OUT"
		;;
	check)
		FILE="${3:-}"
		[ -f "$FILE" ] || usage
		FAIL=0
		fail() { echo "FAIL: $*" >&2; FAIL=1; }
		# every line is key=value and the keys are known and not repeated
		KEYS="$( cut -d= -f1 "$FILE" )"
		while IFS= read -r line; do
			case "$line" in
				version=?* | buildDate=?* | matchbox=?* | boxlang=?*) ;;
				*) fail "unexpected line: $line" ;;
			esac
		done < "$FILE"
		[ "$( echo "$KEYS" | sort | uniq -d | wc -l )" -eq 0 ] || fail "a key is repeated"
		for key in version buildDate; do
			echo "$KEYS" | grep -qx "$key" || fail "missing key $key"
		done
		[ "$( prop "$FILE" version )" = "$( channel_version "$CHANNEL" "$( prop "$GRADLE_PROPERTIES" version )" )" ] \
			|| fail "version does not match $GRADLE_PROPERTIES for the $CHANNEL channel"
		prop "$FILE" buildDate | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$' || fail "buildDate is not yyyy-MM-dd HH:mm:ss"
		if echo "$KEYS" | grep -qx boxlang; then
			[ "$( prop "$FILE" boxlang )" = "$( channel_version "$CHANNEL" "$( prop "$GRADLE_PROPERTIES" boxlangVersion )" )" ] \
				|| fail "boxlang does not match boxlangVersion of $GRADLE_PROPERTIES"
		fi
		[ "$FAIL" -eq 0 ] || exit 1
		echo "ok: $FILE"
		;;
	*) usage ;;
esac
