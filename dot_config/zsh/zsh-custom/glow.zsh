if ! command -v bat >/dev/null || ! command -v glow >/dev/null; then
    return
fi

glow() {
	if [[ $1 == *.md ]]; then
		PAGER='bat' /usr/bin/glow -p "$1"
	else
		bat "$1"
	fi
}
