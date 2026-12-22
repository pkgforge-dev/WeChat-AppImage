#!/bin/sh
# Run with xvfb-run on a machine without a system installation of WeChat.
set -eu
[ "$(id -u)" -ne 0 ]
[ ! -e /opt/wechat ]
export DISABLE_AUTO_UPDATES=1
export HOME
HOME=$(mktemp -d)
export XDG_RUNTIME_DIR="$HOME/runtime"
mkdir -m700 "$XDG_RUNTIME_DIR"
log=$HOME/launch.log

"$@" >"$log" 2>&1 &
pid=$!
# shellcheck disable=SC2329 # Called by the EXIT trap.
cleanup() {
	kill "$pid" 2>/dev/null || :
	wait "$pid" || :
	rm -rf "$HOME"
}
trap cleanup EXIT

# Check the Qt window and a separate Chromium process, not just uruntime.
for attempt in $(seq 1 40); do
	sleep 1
	kill -0 "$pid" 2>/dev/null || break
	if xwininfo -root -tree | grep -Eq '\("wechat" "wechat"\)  +[0-9]{3,}x[0-9]{3,}' &&
	   pgrep -f '/WeChatAppEx .*--type=zygote' >/dev/null; then
		echo "WeChat and WeChatAppEx started on attempt $attempt"
		exit 0
	fi
done
xwininfo -root -tree >&2 || :
tail -60 "$log" >&2
exit 1
