if command -v zoxide >/dev/null; then
    eval "$($(command -v zoxide) init zsh --cmd cd)"
fi
