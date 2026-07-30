if ! command -v nvm >/dev/null; then
    return
fi

NVM_BIN=$(nvm which node | rev | cut -d '/' -f 2- | rev)

if [[ -d $NVM_BIN ]]; then
    export PATH="$PATH:$NVM_BIN"
fi
