#!/bin/sh
set -eu

[ "$(uname -m)" = x86_64 ] || exit 1
WECHAT_SHA256=${WECHAT_SHA256:-$(sh ./scripts/upstream-sha256.sh)}
printf '%s\n' "$WECHAT_SHA256" | grep -Eq '^[a-f0-9]{64}$'

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --needed --noconfirm \
	at-spi2-core gtk3 libcups pipewire-audio pipewire-jack \
	ttf-dejavu xcb-util-cursor

# Pin the reviewed AUR recipe. Its pkgver() reads the actual .deb version.
aur_commit=95f29dfadd67b6fb3e2e8d58bc5f2367ed63ba16
recipe_sha=41f533b83a0322a1405d312fc0765dc94515000f2cf4575355e2bba41be70f60
builddir=$(mktemp -d)
trap 'rm -rf "$builddir"' EXIT
(
	cd "$builddir"
	curl -fsSL --retry 4 -o PKGBUILD \
		"https://raw.githubusercontent.com/archlinux/aur/$aur_commit/PKGBUILD"
	echo "$recipe_sha  PKGBUILD" | sha256sum -c -
	sed -i "s/^md5sums_x86_64=.*/sha256sums_x86_64=('$WECHAT_SHA256')/" PKGBUILD
	grep -q '^sha256sums_x86_64=' PKGBUILD
	make-aur-package
)

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano
