#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export MAIN_BIN=wechat
export STRACE_BINARY=wechat
export DEPLOY_CHROMIUM=1
export DEPLOY_PULSE=1

# Deploy dependencies
quick-sharun ./AppDir/bin/* \
	/usr/lib/libgtk-3.so.0 \
	/usr/lib/libxcb-cursor.so.0 \
	/usr/lib/libxcb-image.so.0 \
	/usr/lib/libxcb-keysyms.so.1 \
	/usr/lib/libxcb-render-util.so.0

runtime=./AppDir/bin/RadiumWMPF/runtime
ln -s crashpad_handler.wmpf "$runtime/crashpad_handler"
# Keep the wrapper out of quick-sharun's executable scan.
chmod +x "$runtime/WeChatAppEx"

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Run the standard quick-sharun test as a regular user in the build container.
testdir=$(mktemp -d)
trap 'rm -rf "$testdir"' EXIT
cp ./dist/*.AppImage "$testdir/"
chown nobody "$testdir"
(
	cd "$testdir"
	runuser -u nobody -- env HOME="$testdir" XDG_RUNTIME_DIR="$testdir" \
		DISABLE_AUTO_UPDATES=1 quick-sharun --test ./*.AppImage
)
