# AnoMUX installer
# (C) Anonoei, Licenced under the MIT license

AINST_SRC="https://github.com/Anonoei/anomux"
AINST_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}/tmux"
# ---------------------- #

# --- bootstrap shared helpers (installed copy, else fetched) --- #
if ! declare -F ash_has &>/dev/null; then
    _ASH_LIB="${ASH_ROOT:-${ASH_PREFIX:-$HOME/.local}/ash}/lib/common.sh"
    if [[ -f "$_ASH_LIB" ]]; then
        source "$_ASH_LIB"
    else
        source <(curl -fsSL "https://raw.githubusercontent.com/${ASH_GH_ORG:-anonoei}/ash-cli/main/lib/common.sh") || { echo "Failed to fetch ash-cli lib" >&2; exit 1; }
    fi
fi
# --------------------------------------------------------------- #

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
    _parse_args "$@"
}

function anomux_pre {
    ash_backup_path "${AINST_ROOT}"
}
function anomux_post {
    return
}

if [ "${BASH_SOURCE[0]}" -ef "$0" ]
then
    _parse_args "$@"
    ash_require git || exit 10
    echo "Cloning AnoMUX..."
    ash_git_clone_or_update "$AINST_SRC" "${AINST_ROOT}"
fi
