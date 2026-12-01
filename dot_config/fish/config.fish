# 禁用 Fish 欢迎语
if status is-interactive
    set fish_greeting
end

# Yazi
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# 设置 eza 作为 ls 的替代
alias ls 'eza --icons --group-directories-first'
alias ll "eza -lh --icons --group-directories-first"
alias la "eza -lha --group-directories-first"
alias lt "eza --tree --icons"

# 设置 clear 命令清屏
alias clear "printf '\033[2J\033[3J\033[1;1H'"

# 设置 fastfetch
if status is-interactive
    fastfetch
end

# 设置 zoxide
zoxide init fish | source

# 设置 starship
starship init fish | source

# SSH 密钥管理，兼容 Herdr
if status is-interactive
    if not set -q SSH_AUTH_SOCK; or not test -S "$SSH_AUTH_SOCK"
        keychain --eval --quiet id_ed25519 | source
    end
end

# ---- pi-memory / qmd（中文检索）----
# pi-memory 的检索后端是 qmd（已全局安装：@tobilu/qmd）。
# 只调两个默认值：中文退出摘要生成偏慢，语义检索首次要加载向量模型。
set -gx PI_MEMORY_EXIT_SUMMARY_TIMEOUT_MS 25000
set -gx PI_MEMORY_QMD_SEARCH_TIMEOUT_MS 60000

# 所有模式统一使用闪烁竖线光标
set -g fish_cursor_default line blink
set -g fish_cursor_insert line blink
set -g fish_cursor_replace line blink
set -g fish_cursor_replace_one line blink
set -g fish_cursor_visual line blink
set -g fish_cursor_external line blink

function cursor_prompt --on-event fish_prompt
    printf '\e[5 q'
end

function cursor_preexec --on-event fish_preexec
    printf '\e[5 q'
end

function cursor_postexec --on-event fish_postexec
    printf '\e[5 q'
end

