# shellcheck shell=bash
# Sourced by scripts/sync.sh
link_into "$HOME/.claude" "$DIR"/claude/*
link_into "${XDG_CONFIG_HOME:-$HOME/.config}" "$DIR"/linux/alacritty

if [[ ${XDG_CURRENT_DESKTOP:-} == *GNOME* ]]; then
	gsettings set org.gnome.desktop.input-sources show-all-sources true
	gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'eu'), ('xkb', 'se')]"
fi
