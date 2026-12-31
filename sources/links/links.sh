#!/bin/sh
# links [-g] [address]: the web browser, -g with pictures. At the first start it gets
# settings that suit the console; "Setup, Save options" in its menu changes them.
# Without an address it opens the bookmarks, if there are any.
B=/mnt/cf/bookmarks.html	# on the card, so that they outlive a new rootfs.img
D=$HOME/.links
if [ ! -f "$D/links.cfg" ]; then
	mkdir -p "$D"
	{
		for t in linux xterm xterm-256color screen screen-256color tmux-256color; do echo "terminal \"$t\" 1 0 1 utf-8"; done
		echo "html_font_size 13"
		echo "menu_font_size 13"
		[ ! -d "${B%/*}" ] || echo "bookmarks_file \"$B\""
	} > "$D/links.cfg"
fi
case $*:$# in
:0 | -g:1) [ ! -f "$B" ] || set -- "$@" "$B" ;;
esac
# A page too big for the memory: links stops with "out of memory". Without a limit it takes the
# place of all programs, and the whole Jornada hangs. 500 KB are for its own code.
L=$(($(awk '/^MemAvailable/ { print $2 }' /proc/meminfo) - 500))
[ $L -gt 2500 ] || L=2500
ulimit -d $L
exec /usr/libexec/links "$@"
