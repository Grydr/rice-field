vcpkg_path=("$HOME/Sources/vcpkg" "$HOME/.local/share/vcpkg")

for vcpkg_dir in ${vcpkg_path[@]}; do
    if [[ -d $vcpkg_dir ]]; then
        export VCPKG_ROOT="${vcpkg_dir}"
        export VCPKG_TOOLCHAIN="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake"
        export PATH=$VCPKG_ROOT:$PATH

        export PKG_CONFIG_PATH=$VCPKG_ROOT/installed/x64-linux/lib/pkgconfig:$PKG_CONFIG_PATH
        export LD_LIBRARY_PATH=$VCPKG_ROOT/installed/x64-linux/lib:$LD_LIBRARY_PATH

        export CMAKE_TOOLCHAIN_FILE="$VCPKG_TOOLCHAIN"
        export CMAKE_EXPORT_COMPILE_COMMANDS=ON

        source $VCPKG_ROOT/scripts/vcpkg_completion.zsh
        return
    fi
done
