#!/usr/bin/env bash
# If variable already defined than using it instead of this script location
# Useful for termux environment

# Where user store its documents, saves, etc.
# By default its user's $HOME directory
# To change value this variables should be defined before calling this script
HOME_MYFILES="${HOME_MYFILES:-$HOME}"
# Used for bookmarks and scripts
HOME_WORKSPACE="${HOME_WORKSPACE:-$(realpath "$(dirname "$0")")}"

XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

LINK_CONFIGS=(
	"MangoHud"
	"chromium-flags.conf"
	"code-flags.conf"
	"emacs/init.el"
	"emacs/custom.el"
	"firejail"
	"foot"
	"fuzzel"
	"gamemode.ini"
	"hypr"
	"kanshi"
	"kitty"
	"mako"
	"niri"
	"nvim/init.lua"
	"qutebrowser/bookmarks"
	"qutebrowser/config.py"
	"qutebrowser/greasemonkey"
	"qutebrowser/quickmarks"
	"sway"
	"swaybg"
	"swaylock"
	"waybar"
	"wireproxy"
	"wofi"
	"xdg-desktop-portal"
)

LINK_DATAS=(
	"color-schemes/MinecraftNet.colors"
	"color-schemes/JustDark.colors"
)

LINK_SYSTEMDS=(
	"user/idle-hyprland.service"
	"user/idle-niri.service"
	"user/kanshi.service"
	"user/niri-exit.service"
	"user/swaybg-random.service"
	"user/swaybg-single.service"
	"user/wireproxy.service"
)

SHELL_SOURCES_HOME=(
	"profile"
	"bashrc"
)

SHELL_VARS=(
	"HOME_MYFILES=\"$HOME_MYFILES\""
	"HOME_WORKSPACE=\"$HOME_WORKSPACE\""
)

link() {
	in="$1"
	out="$2"

	unlink "$out" &> /dev/null
	if [ -d "$out" ] || [ -f "$out" ]; then
		echo "Error: $out is not a link. Manually backup this dir/file or delete it"
		return
	fi

	# For situations, when links nvim/init.lua instead of full nvim directory
	targetdir="$(dirname "$out")"
	[ ! -d "$targetdir" ] && mkdir -p "$targetdir"
	ln -s "$in" "$out"
}

shell_source() {
	in="$1"
	out="$2"

	if [ ! -f "$out" ] || [ "$(grep "source \"$in\"" < "$out")" == "" ]; then
		echo "source \"$in\"" >> "$out"
	fi
}

shell_var() {
	in="$1"
	out="$2"

	if [ ! -f "$out" ] || [ "$(grep "export $in" < "$out")" == "" ]; then
		echo "export $in" >> "$out"
	fi
}

echo "HOME_WORKSPACE is $HOME_WORKSPACE"

menus="/etc/xdg/menus"
if [ -f "$menus/plasma-applications.menu" ]; then
	link "$menus/plasma-applications.menu" "$XDG_CONFIG_HOME/menus/applications.menu"
elif [ -f "$menus/arch-applications.menu" ]; then
	link "$menus/arch-applications.menu" "$XDG_CONFIG_HOME/menus/applications.menu"
else
	echo "No suitable .menu file present in $menus"
fi

for file in "${LINK_CONFIGS[@]}"; do
	link "$HOME_WORKSPACE/config/$file" "$XDG_CONFIG_HOME/$file"
done

for file in "${LINK_DATAS[@]}"; do
	link "$HOME_WORKSPACE/config/$file" "$XDG_DATA_HOME/$file"
done

for file in "${LINK_SYSTEMDS[@]}"; do
	link "$HOME_WORKSPACE/config/systemd/$file" "$XDG_CONFIG_HOME/systemd/$file"
done

for var in "${SHELL_VARS[@]}"; do
	shell_var "$var" "$HOME/.profile"
	shell_var "$var" "$HOME/.bash_profile"
done

for file in "${SHELL_SOURCES_HOME[@]}"; do
	shell_source "$HOME_WORKSPACE/config/$file" "$HOME/.$file"
	shell_source "$HOME/.$file" "$HOME/.bash_profile"
done

echo "Finished"
