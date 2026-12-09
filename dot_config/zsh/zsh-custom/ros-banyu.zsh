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

use_ardupilot() {
    local venv_link="$HOME/python_venv/ardupilot_venv"
    local venv_path
    if [[ -e "$venv_link" ]]; then
        venv_path=$(realpath "$venv_link")
    fi
    if [[ -n "$venv_path" && -f "$venv_path/bin/activate" ]]; then
        source "$venv_path/bin/activate"
    else
        echo "ArduPilot venv not found at $venv_link" >&2
        return 1
    fi
}

use_openvino() {
    local ov_root="$HOME/python_venv/openvino_env/lib/python3.12/site-packages/openvino"
    if [[ ! -d "$ov_root/cmake" || ! -d "$ov_root/libs" ]]; then
        echo "OpenVINO runtime not found under $ov_root" >&2
        return 1
    fi
    export OpenVINO_DIR="$ov_root/cmake"
    case ":${LD_LIBRARY_PATH:-}:" in
        *":$ov_root/libs:"*) ;;
        *) export LD_LIBRARY_PATH="$ov_root/libs${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" ;;
    esac
}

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
