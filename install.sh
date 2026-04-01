# AnoMUX installer
# (C) Anonoei, Licenced under the MIT license

AINST_SRC="https://github.com/Anonoei/anomux"
AINST_ROOT="${HOME}/.config/tmux"
# ---------------------- #

function _show_help {
    echo "AnoMUX installer"
    echo ""
    echo "Arguments:"
    echo "  -h|--help..................show this message"
}

function _parse_args {
    if [[ $# -eq 0 ]]; then
        return
    fi
    AINST_ARG=$1
    shift
    case $AINST_ARG in
        -h|--help)
            _show_help
            exit 0
            ;;
        *)
            echo "Unknown argument! $AINST_ARG"
            exit 1
            ;;
    esac
    _parse_args $*
}

function anomux_pre {
    [[ -d "${AINST_ROOT}.bak" ]] && rm -rf "${AINST_ROOT}.bak"
    [[ -d "${AINST_ROOT}" ]] && mv "${AINST_ROOT}" "${AINST_ROOT}.bak"
    [[ -d "${AINST_ROOT}" ]] && rm -rf "${AINST_ROOT}"
    mkdir -p "${AINST_ROOT}" && rm -rf "${AINST_ROOT}"
}
function anomux_post {
    return
}

if [ "${BASH_SOURCE[0]}" -ef "$0" ]
then
    _parse_args $*
    if ! command -v git &> /dev/null; then
        echo "Missing required package: git"
        exit 10
    fi
    echo "Cloning AnoMUX..."
    git clone $AINST_SRC "${AINST_ROOT}"
fi
