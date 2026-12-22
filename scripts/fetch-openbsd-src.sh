#!/bin/sh
# Fetch the upstream OpenBSD src tree into an ignored vendor directory.
# This script does not build, install, or modify the running operating system.

set -eu

if [ "$(uname -s)" != "OpenBSD" ]; then
    echo "This helper is intended to run inside the OpenBSD development VM." >&2
    exit 1
fi

if ! command -v cvs >/dev/null 2>&1; then
    echo "cvs is required but was not found." >&2
    exit 1
fi

: "${OPENBSD_CVS_TAG:?Set OPENBSD_CVS_TAG to the source tag matching the installed OpenBSD release}"

CVSROOT="${CVSROOT:-anoncvs@anoncvs1.usa.openbsd.org:/cvs}"
ROOT_DIR=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
VENDOR_DIR="$ROOT_DIR/vendor/openbsd"

if [ -e "$VENDOR_DIR/src" ]; then
    echo "Refusing to overwrite existing source tree: $VENDOR_DIR/src" >&2
    echo "Use a separate clean checkout or remove that directory deliberately first." >&2
    exit 1
fi

mkdir -p "$VENDOR_DIR"
cd "$VENDOR_DIR"

echo "Fetching OpenBSD src at tag: $OPENBSD_CVS_TAG"
echo "CVS root: $CVSROOT"
cvs -qd "$CVSROOT" checkout -r "$OPENBSD_CVS_TAG" -P src

echo "OpenBSD source checkout completed."
echo "Review upstream instructions before attempting any build."
