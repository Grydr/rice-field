export VCPKG_ROOT="$HOME/.local/share/vcpkg"
export VCPKG_TOOLCHAIN="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake"

if [[ -d $VCPKG_ROOT ]]; then
    export PATH=$VCPKG_ROOT:$PATH
    source $VCPKG_ROOT/scripts/vcpkg_completion.zsh
fi
