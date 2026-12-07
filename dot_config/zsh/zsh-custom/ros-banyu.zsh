if [[ -z $CONTAINER_ID && -z $ROS_DISTRO ]]; then
    return
fi

if command -v zoxide >/dev/null; then
    eval "$(zoxide init zsh --cmd cd)"
fi

if [[ -d "/opt/ros" ]]; then
    source /opt/ros/$ROS_DISTRO/setup.zsh
fi

ardupilot_ws_dir="$HOME/Dev/ardupilot_ws"
if [[ -d $ardupilot_ws_dir/ardupilot ]]; then
    source $ardupilot_ws_dir/ardupilot/Tools/completion/completion.zsh
fi

if [[ -d $ardupilot_ws_dir/ardupilot/.venv ]]; then
    venv_path=$(realpath $ardupilot_ws_dir/ardupilot/.venv)
    source $venv_path/bin/activate
fi

export PATH=/opt/gcc-arm-none-eabi-10-2020-q4-major/bin:$PATH
export PATH=/usr/lib/ccache:$PATH
export PATH="${ardupilot_ws_dir}/ardupilot/build/sitl/bin":$PATH
export PATH="${ardupilot_ws_dir}/ardupilot/Tools/autotest:"$PATH

if [[ -d $ardupilot_ws_dir/ardupilot_gazebo ]]; then
    ardupilot_gazebo_dir=$ardupilot_ws_dir/ardupilot_gazebo
    if [[ $GZ_VERSION == "fortress" ]]; then
        export IGN_GAZEBO_SYSTEM_PLUGIN_PATH=${ardupilot_gazebo_dir}/build:$IGN_GAZEBO_SYSTEM_PLUGIN_PATH
        export IGN_GAZEBO_RESOURCE_PATH=${ardupilot_gazebo_dir}/models:${ardupilot_gazebo_dir}/worlds:$IGN_GAZEBO_RESOURCE_PATH
    else
        export GZ_SIM_SYSTEM_PLUGIN_PATH=${ardupilot_gazebo_dir}/build:$GZ_SIM_SYSTEM_PLUGIN_PATH
        export GZ_SIM_RESOURCE_PATH=${ardupilot_gazebo_dir}/models:${ardupilot_gazebo_dir}/worlds:$GZ_SIM_RESOURCE_PATH
    fi
fi

# command_not_found_handle() {
# # don't run if not in a container
#   if [ ! -e /run/.containerenv ] && [ ! -e /.dockerenv ]; then
#     exit 127
#   fi
#
#   distrobox-host-exec "${@}"
# }
# if [ -n "${ZSH_VERSION-}" ]; then
#   command_not_found_handler() {
#     command_not_found_handle "$@"
#  }
# fi
