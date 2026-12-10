#!/bin/bash
#
# Installs TestBox and its globber dependency into ./testbox, the same way CI does.
# Pinned versions, so a run is repeatable. Needs curl, unzip and git.

set -euo pipefail
cd "$( dirname "${BASH_SOURCE[0]}" )/../.."

TESTBOX_VERSION="${TESTBOX_VERSION:-7.2.2}"
GLOBBER_VERSION="${GLOBBER_VERSION:-3.2.0}"

if [ -f testbox/system/runners/BoxLangRunner.bx ] && [ -f testbox/system/modules/globber/ModuleConfig.cfc ]; then
	echo "testbox already installed"
	exit 0
fi

WORK="$( mktemp -d )"
trap 'rm -rf "$WORK"' EXIT

curl -fsSL -o "$WORK/testbox.zip" "https://downloads.ortussolutions.com/ortussolutions/testbox/${TESTBOX_VERSION}/testbox-${TESTBOX_VERSION}.zip"
unzip -q "$WORK/testbox.zip" -d "$WORK/unzipped"
rm -rf testbox
# the zip holds either the testbox folder or its contents
if [ -d "$WORK/unzipped/testbox" ]; then
	mv "$WORK/unzipped/testbox" testbox
else
	mv "$WORK/unzipped" testbox
fi

git clone -q --depth 1 --branch "v$GLOBBER_VERSION" https://github.com/Ortus-Solutions/globber "$WORK/globber"
mkdir -p testbox/system/modules
rm -rf testbox/system/modules/globber
mv "$WORK/globber" testbox/system/modules/globber
rm -rf testbox/system/modules/globber/.git
echo "installed testbox ${TESTBOX_VERSION} and globber ${GLOBBER_VERSION}"
