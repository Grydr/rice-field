use_ardupilot() {
    local venv_link="$HOME/Dev/ardupilot_ws/ardupilot/.venv"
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

