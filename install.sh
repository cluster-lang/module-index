#!/usr/bin/env bash
# ==============================================================================
# Cluster Package Index (CPI) Universal 1-Terminal Installer
# Usage: ./install.sh <package-name> [destination-dir]
# Or:    ./install.sh info <package-name>
# Or:    ./install.sh help
# Contributor: zk-mohammad <zk-mohammad@proton.me>
# License: CCFL-2.0
# ==============================================================================

set -e

CMD="$1"

if [ -z "$CMD" ] || [ "$CMD" = "help" ] || [ "$CMD" = "--help" ] || [ "$CMD" = "-h" ]; then
    echo "================================================================================"
    echo "              ⚡ CLUSTER PACKAGE INDEX (CPI) — 1-TERMINAL INSTALLER            "
    echo "================================================================================"
    echo "Index Coverage: 550,029 Packages across 110 Volumes (CCFL v2.0)"
    echo "Contributor:   zk-mohammad <zk-mohammad@proton.me>"
    echo ""
    echo "Usage:"
    echo "  $0 <package-name> [destination-dir]     Install package directly"
    echo "  $0 info <package-name>                  Show volume & domain resolution"
    echo "  $0 help                                 Show this guide"
    echo ""
    echo "Examples:"
    echo "  $0 cl-m3-button-component-stage-1"
    echo "  $0 cl-cupertino-nav-bar-stage-42"
    echo "  $0 cl-swiftui-gauge-stage-100"
    echo "  $0 cl-stl-vector-stage-15"
    echo "  $0 cl-crypto-chacha-qr-stage-50"
    echo "  $0 cl-go-channel-mpsc-stage-88"
    echo "================================================================================"
    exit 0
fi

INFO_ONLY=0
if [ "$CMD" = "info" ] || [ "$CMD" = "--info" ]; then
    INFO_ONLY=1
    PKG="$2"
    DEST="./packages"
    if [ -z "$PKG" ]; then
        echo "Error: Please specify package name: $0 info <package-name>"
        exit 1
    fi
else
    PKG="$CMD"
    DEST="${2:-./packages}"
fi

echo "🔍 Locating package '$PKG' across 110 Cluster volumes..."

# Extract stage number if present
STAGE=$(echo "$PKG" | grep -o -E '[0-9]+$' || echo "1")
[ -z "$STAGE" ] && STAGE=1

VOL=""
DOM=""

case "$PKG" in
    cl-m3-button-*)
        VOL="cl-module-vol-101"; DOM="flutter-m3-buttons" ;;
    cl-m3-nav-*)
        VOL="cl-module-vol-102"; DOM="flutter-m3-navigation" ;;
    cl-m3-card-*)
        VOL="cl-module-vol-103"; DOM="flutter-m3-surfaces" ;;
    cl-m3-input-*)
        VOL="cl-module-vol-104"; DOM="flutter-m3-forms" ;;
    cl-cupertino-nav-*)
        VOL="cl-module-vol-105"; DOM="apple-cupertino-buttons-nav" ;;
    cl-cupertino-segmented-*)
        VOL="cl-module-vol-106"; DOM="apple-cupertino-controls" ;;
    cl-swiftui-section-*)
        VOL="cl-module-vol-107"; DOM="swiftui-forms-lists" ;;
    cl-swiftui-gauge-*)
        VOL="cl-module-vol-108"; DOM="swiftui-nav-gauges" ;;
    cl-layout-grid-*)
        VOL="cl-module-vol-109"; DOM="cross-platform-layouts" ;;
    cl-screen-template-*)
        VOL="cl-module-vol-110"; DOM="cross-platform-templates" ;;
    cl-spline-*|cl-ode-*|cl-fft-*|cl-linear-*|cl-interp-*)
        DOM="python-numpy-scipy"
        VOL_NUM=$(( 11 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 19 ] && VOL_NUM=19
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-df-*)
        DOM="python-pandas"
        VOL_NUM=$(( 20 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 28 ] && VOL_NUM=28
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-iter-*|cl-coll-*|cl-hash-*|cl-json-*|cl-url-*)
        DOM="python-stdlib"
        VOL_NUM=$(( 29 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 37 ] && VOL_NUM=37
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-stl-*)
        DOM="cpp-stl-containers"
        VOL_NUM=$(( 38 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 46 ] && VOL_NUM=46
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-sort-*|cl-algo-*|cl-bit-*)
        DOM="cpp-stl-algorithms"
        VOL_NUM=$(( 47 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 55 ] && VOL_NUM=55
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-spatial-*|cl-phys-*|cl-geom-*)
        DOM="cpp-geometry-physics"
        VOL_NUM=$(( 56 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 64 ] && VOL_NUM=64
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-rust-*|cl-iter-fold-*)
        DOM="rust-core-alloc"
        VOL_NUM=$(( 65 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 73 ] && VOL_NUM=73
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-serde-*|cl-regex-*|cl-crypto-*|cl-zkp-*|cl-rand-*)
        DOM="rust-serde-crypto"
        VOL_NUM=$(( 74 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 82 ] && VOL_NUM=82
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-go-*)
        DOM="go-sync-network"
        VOL_NUM=$(( 83 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 91 ] && VOL_NUM=91
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    cl-micro-*)
        DOM="go-microservices"
        VOL_NUM=$(( 92 + (STAGE - 1) / 5000 ))
        [ "$VOL_NUM" -gt 100 ] && VOL_NUM=100
        VOL=$(printf "cl-module-vol-%03d" "$VOL_NUM")
        ;;
    *)
        # Check volumes 001..010
        VOL="cl-module-vol-001"
        DOM="general-ecosystem"
        for v in $(seq -w 1 10); do
            CANDIDATE="/media/alamgir-zk/debian13-hdd/alamgir-zk/zk-company/cluster-lang-org/packages/cl-module-vol-$v"
            if [ -d "$CANDIDATE" ]; then
                MATCH=$(find "$CANDIDATE" -maxdepth 2 -type d -name "$PKG" 2>/dev/null | head -n 1)
                if [ -n "$MATCH" ]; then
                    VOL="cl-module-vol-$v"
                    DOM=$(basename "$(dirname "$MATCH")")
                    break
                fi
            fi
        done
        ;;
esac

echo "✔ Resolved: $PKG"
echo "  Volume:  $VOL"
echo "  Domain:  $DOM"
echo "  Remote:  https://github.com/cluster-lang/$VOL.git"

if [ "$INFO_ONLY" -eq 1 ]; then
    echo "--------------------------------------------------------------------------------"
    echo "Install command: ./install.sh $PKG [destination-dir]"
    echo "1-liner: curl -sSL https://raw.githubusercontent.com/cluster-lang/module-index/main/install.sh | bash -s $PKG"
    exit 0
fi

TARGET_DIR="$DEST/$PKG"
mkdir -p "$DEST"

# 1. Check local packages directory first
LOCAL_VOL_PATH="/media/alamgir-zk/debian13-hdd/alamgir-zk/zk-company/cluster-lang-org/packages/$VOL/$DOM/$PKG"
if [ -d "$LOCAL_VOL_PATH" ]; then
    echo "📦 Installing from local volume cache: $LOCAL_VOL_PATH -> $TARGET_DIR"
    cp -r "$LOCAL_VOL_PATH" "$TARGET_DIR"
    echo "🎉 Successfully installed '$PKG' to '$TARGET_DIR'!"
    exit 0
fi

# 2. Remote Git Sparse Checkout
echo "🌐 Downloading from remote repository git@github.com:cluster-lang/$VOL.git..."
TMP_DIR=$(mktemp -d)
git clone --depth 1 --filter=blob:none --no-checkout "https://github.com/cluster-lang/$VOL.git" "$TMP_DIR"
cd "$TMP_DIR"
git sparse-checkout set "$DOM/$PKG"
git checkout main
cp -r "$DOM/$PKG" "$TARGET_DIR"
rm -rf "$TMP_DIR"
echo "🎉 Successfully downloaded and installed '$PKG' to '$TARGET_DIR'!"
