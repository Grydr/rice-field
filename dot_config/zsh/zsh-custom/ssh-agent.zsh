if [[ -n $CONTAINER_ID ]]; then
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
if [ ! -f "$SSH_AUTH_SOCK" ]; then
    source "$XDG_RUNTIME_DIR/ssh-agent.env" >/dev/null
fi
