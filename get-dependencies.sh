#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --needed --noconfirm \
	at-spi2-core    \
	gtk3            \
	libcups         \
	pipewire-audio  \
	pipewire-jack   \
	ttf-dejavu      \
	xcb-util-cursor

make-aur-package wechat-bin

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano
