#!/usr/bin/env bash
# ==============================================================================
# Cluster Package Index (CPI) Universal 1-Terminal Installer
# Usage: ./install.sh <package-name> [destination-dir]
# Example: ./install.sh cl-m3-button-component-stage-1
# Contributor: zk-mohammad <zk-mohammad@proton.me>
# License: CCFL-2.0
# ==============================================================================

set -e

PKG="$1"
DEST="${2:-./packages}"

if [ -z "$PKG" ]; then
    echo "⚡ Cluster Package Installer"
    echo "Usage: $0 <package-name> [destination-dir]"
    echo ""
    echo "Examples:"
    echo "  $0 cl-m3-button-component-stage-1"
    echo "  $0 cl-crypto-chacha-qr-stage-50"
    echo "  $0 cl-df-category-bucket-stage-12"
    exit 1
fi

echo "🔍 Locating package '$PKG' across 110 Cluster volumes..."

# Determine volume and domain from prefix patterns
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
        VOL="cl-module-vol-011"; DOM="python-numpy-scipy" ;;
    cl-df-*)
        VOL="cl-module-vol-020"; DOM="python-pandas" ;;
    cl-iter-*|cl-coll-*|cl-hash-*|cl-json-*|cl-url-*)
        VOL="cl-module-vol-029"; DOM="python-stdlib" ;;
    cl-stl-*)
        VOL="cl-module-vol-038"; DOM="cpp-stl-containers" ;;
    cl-sort-*|cl-algo-*|cl-bit-*)
        VOL="cl-module-vol-047"; DOM="cpp-stl-algorithms" ;;
    cl-spatial-*|cl-phys-*|cl-geom-*)
        VOL="cl-module-vol-056"; DOM="cpp-geometry-physics" ;;
    cl-rust-*|cl-iter-fold-*)
        VOL="cl-module-vol-065"; DOM="rust-core-alloc" ;;
    cl-serde-*|cl-regex-*|cl-crypto-*|cl-zkp-*|cl-rand-*)
        VOL="cl-module-vol-074"; DOM="rust-serde-crypto" ;;
    cl-go-*)
        VOL="cl-module-vol-083"; DOM="go-sync-network" ;;
    cl-micro-*)
        VOL="cl-module-vol-092"; DOM="go-microservices" ;;
    *)
        VOL="cl-module-vol-001"; DOM="general-ecosystem" ;;
esac

echo "✔ Resolved: $PKG -> Volume: $VOL, Domain: $DOM"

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
