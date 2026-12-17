#================================================
# MINIMAL ZSH CONFIGURATION
#================================================

CONFIG_DIR="$HOME/.config/zsh"

for config_file in \
	"$CONFIG_DIR/options.zsh" \
	"$CONFIG_DIR/aliases.zsh" \
	"$CONFIG_DIR/prompt.zsh"
do
	[[ -r "$config_file" ]] && source "$config_file"
done
