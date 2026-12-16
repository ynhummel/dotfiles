#!/bin/sh
# Equivalente ao vim-tmux-navigator para o herdr.
# Uso: vim-navigate.sh left|down|up|right
# Se o processo em primeiro plano do pane for vim/nvim, repassa Ctrl+<hjkl>
# para ele; caso contrário, move o foco para o pane vizinho.

dir=$1
case $dir in
    left)  key=ctrl+h ;;
    down)  key=ctrl+j ;;
    up)    key=ctrl+k ;;
    right) key=ctrl+l ;;
    *) echo "uso: $0 left|down|up|right" >&2; exit 1 ;;
esac

herdr=${HERDR_BIN_PATH:-herdr}
pane=${HERDR_ACTIVE_PANE_ID:?HERDR_ACTIVE_PANE_ID não definido}

if "$herdr" pane process-info --pane "$pane" 2>/dev/null \
    | jq -r '.result.process_info.foreground_processes[].name' \
    | grep -qiE '^g?(view|n?vim?x?)(diff)?$'; then
    exec "$herdr" pane send-keys "$pane" "$key"
else
    exec "$herdr" pane focus --pane "$pane" --direction "$dir"
fi
