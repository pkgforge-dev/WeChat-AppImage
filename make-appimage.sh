#!/bin/sh
set -eu

ARCH=$(uname -m)
VERSION=$(pacman -Q wechat-bin | awk '{print $2; exit}')
export ARCH VERSION
export OUTPATH=./dist
export OUTNAME="wechat-$VERSION-$ARCH.AppImage"
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/512x512/apps/wechat.png
export DESKTOP=/usr/share/applications/wechat.desktop
export MAIN_BIN=wechat
export STRACE_BINARY=wechat
export DEPLOY_CHROMIUM=1
export DEPLOY_PULSE=1

# Keep the non-FHS layout. The browser ships its own, different crash handler.
mkdir -p ./AppDir/bin
cp -a /opt/wechat/. ./AppDir/bin/
runtime=./AppDir/bin/RadiumWMPF/runtime
mv "$runtime/crashpad_handler" "$runtime/crashpad_handler.wmpf"

# Deploy dependencies
quick-sharun ./AppDir/bin/* \
	/usr/lib/libgtk-3.so.0 \
	/usr/lib/libxcb-cursor.so.0 \
	/usr/lib/libxcb-image.so.0 \
	/usr/lib/libxcb-keysyms.so.1 \
	/usr/lib/libxcb-render-util.so.0

ln -s crashpad_handler.wmpf "$runtime/crashpad_handler"
sed -i -e "s|^Exec=.*|Exec=wechat %U|" -e "s|^Icon=.*|Icon=wechat|" \
	-e "s|^Categories=.*|Categories=Network;InstantMessaging;|" ./AppDir/wechat.desktop

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test with a disposable, unprivileged home inside the build container.
testdir=$(mktemp -d)
trap 'rm -rf "$testdir"' EXIT
cp "./dist/$OUTNAME" "$testdir/"
chown nobody "$testdir"
(
	cd "$testdir"
	runuser -u nobody -- env HOME="$testdir" XDG_RUNTIME_DIR="$testdir" DISABLE_AUTO_UPDATES=1 \
		quick-sharun --test "./$OUTNAME"
)

cd dist
test -s "$OUTNAME.zsync"
test "$("./$OUTNAME" --appimage-updateinformation)" = "$UPINFO"
grep -axF "Filename: $OUTNAME" "$OUTNAME.zsync"
sha256sum "$OUTNAME" > "$OUTNAME.sha256"
