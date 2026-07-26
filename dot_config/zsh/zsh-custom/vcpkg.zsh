export VCPKG_ROOT="$HOME/.local/share/vcpkg"
export VCPKG_TOOLCHAIN="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake"

export PATH=$VCPKG_ROOT:$PATH

if [[ -d $VCPKG_ROOT ]]; then
    source $VCPKG_ROOT/scripts/vcpkg_completion.zsh
fi
