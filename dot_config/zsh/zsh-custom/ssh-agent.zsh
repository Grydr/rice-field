if [[ -n $CONTAINER_ID ]]; then
    if [[ ! -S "$SSH_AUTH_SOCK" && -r "$XDG_RUNTIME_DIR/ssh-agent.env" ]]; then
        source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
    fi
    return
fi

if [[ -f /etc/os-release ]]; then
    . /etc/os-release
    OS=$NAME
fi

if [[ $OS == *"Fedora"* ]]; then
    return
fi

if ! pgrep -u "$USER" ssh-agent > /dev/null; then
    ssh-agent -t 2h >! "$XDG_RUNTIME_DIR/ssh-agent.env"
fi
if [[ ! -S "$SSH_AUTH_SOCK" && -r "$XDG_RUNTIME_DIR/ssh-agent.env" ]]; then
    source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
fi
