#!/bin/sh
set -eu

# Tencent replaces the .deb in place. The AUR recipe uses SKIP, so require
# the hash published independently by Flathub for this exact download.
manifest=$(curl -fsSL --retry 4 \
	https://raw.githubusercontent.com/flathub/com.tencent.WeChat/master/com.tencent.WeChat.yaml)
sha=$(printf '%s\n' "$manifest" | awk '
	$1 == "url:" {
		match_url = ($2 == "https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb")
	}
	match_url && $1 == "sha256:" { print $2; exit }
')
if ! printf '%s\n' "$sha" | grep -Eq '^[a-f0-9]{64}$'; then
	echo "Cannot find the x86_64 WeChat checksum in the Flathub manifest" >&2
	exit 1
fi
printf '%s\n' "$sha"
