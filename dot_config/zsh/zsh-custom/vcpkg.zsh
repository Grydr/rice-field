if [[ -d $VCPKG_ROOT ]]; then
    export VCPKG_TOOLCHAIN="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake"
    export PATH=$VCPKG_ROOT:$PATH

    export PKG_CONFIG_PATH=$VCPKG_ROOT/installed/x64-linux/lib/pkgconfig:$PKG_CONFIG_PATH
    export LD_LIBRARY_PATH=$VCPKG_ROOT/installed/x64-linux/lib:$LD_LIBRARY_PATH

    source $VCPKG_ROOT/scripts/vcpkg_completion.zsh
fi
