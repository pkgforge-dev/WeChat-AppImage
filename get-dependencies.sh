#!/bin/sh

set -eu

case "$(uname -m)" in
	x86_64) arch=x86_64 ;;
	aarch64) arch=arm64 ;;
	*) echo "Unsupported WeChat architecture: $(uname -m)" >&2; exit 1 ;;
esac

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --needed --noconfirm \
	alsa-lib            \
	at-spi2-core        \
	gtk3                \
	libatomic           \
	libcups             \
	libpulse            \
	libvlc              \
	libxkbcommon-x11    \
	pipewire-audio      \
	pipewire-jack       \
	ttf-dejavu          \
	xcb-util-cursor     \
	xcb-util-image      \
	xcb-util-keysyms    \
	xcb-util-renderutil \
	xcb-util-wm

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

echo "Downloading WeChat..."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
url=https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_$arch.deb
curl -fsSL --retry 3 --retry-all-errors --speed-limit 1024 --speed-time 30 \
	"$url" -o "$tmp/wechat.deb"
bsdtar -xf "$tmp/wechat.deb" -C "$tmp" control.tar.xz data.tar.xz
version=$(bsdtar -xOf "$tmp/control.tar.xz" ./control |
	awk '$1 == "Version:" {print $2; exit}')
echo "${version:?Missing WeChat version}" > ~/version

# Preserve our launcher and distinguish the browser's crash handler from WeChat's.
bsdtar -xf "$tmp/data.tar.xz" -C ./AppDir/bin --strip-components 3 \
	-s ',/RadiumWMPF/runtime/WeChatAppEx$,~.bin,' \
	-s ',/RadiumWMPF/runtime/crashpad_handler$,~.wmpf,' \
	./opt/wechat
