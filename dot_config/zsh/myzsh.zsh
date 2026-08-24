if [[ -z "$ZSH_CUSTOM" ]]; then
  export ZSH_CUSTOM=~/.config/zsh/zsh-custom
fi

if command -v mise >/dev/null; then
    eval "$(mise activate zsh)"
    eval "$(mise completion zsh)"
fi

if command -v starship > /dev/null; then
    eval "$(starship init zsh)"
    eval "$(starship completions zsh)"
fi

command_not_found_handle() {
# don't run if not in a container
  if [ ! -e /run/.containerenv ] && [ ! -e /.dockerenv ]; then
    exit 127
  fi

  distrobox-host-exec "${@}"
}
if [ -n "${ZSH_VERSION-}" ]; then
  command_not_found_handler() {
    command_not_found_handle "$@"
 }
fi

if command -v fastfetch >/dev/null; then
    fastfetch
fi

for config_file (${ZSH_CUSTOM}/*.zsh); do
  source "$config_file"
done
unset config_file
