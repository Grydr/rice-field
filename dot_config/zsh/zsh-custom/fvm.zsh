export FVM_CACHE_PATH="$HOME/.local/share/fvm"

if [[ -d $FVM_CACHE_PATH ]]; then
    export PATH="$FVM_CACHE_PATH/bin":$PATH
fi

if command -v fvm >/dev/null; then
    export PATH="$FVM_CACHE_PATH/default/bin":$PATH
fi

if command -v flutter >/dev/null || command -v dart >/dev/null; then
    export PATH=$PATH:$HOME/.pub-cache/bin
fi

