#!/usr/bin/env bash

# TLP-PD 电源模式与内屏刷新率、亮度联动

apply_profile() (
    # 避免 kanshi 和 D-Bus 同时修改显示器
    exec 9>"${XDG_RUNTIME_DIR:?}/niri-power-refresh.lock"
    flock -x 9 || exit 1

    profile=$(tlpctl get) || exit 1

    case "$profile" in
        power-saver)
            hz=60
            brightness=35
            ;;
        balanced)
            hz=120
            brightness=60
            ;;
        performance)
            hz=120
            brightness=70
            ;;
        *)
            printf 'Unknown power profile: %s\n' "$profile" >&2
            exit 1
            ;;
    esac

    outputs=$(niri msg --json outputs) || exit 1

    # 内屏关闭时不进行任何操作
    current=$(jq -er '
        ."eDP-1"
        | select(.logical != null and .current_mode != null)
        | .modes[.current_mode].refresh_rate
    ' <<< "$outputs") || exit 0

    # 刷新率不一致时才修改
    if [[ "$current" != "$((hz * 1000))" ]]; then
        niri msg output eDP-1 mode \
            "2560x1600@${hz}.000" || exit 1
    fi

    # 调整内屏亮度
    brightnessctl -c backlight set "${brightness}%"
)

case "${1:---watch}" in
    --once)
        apply_profile
        ;;

    --watch)
        # 启动时立即同步
        apply_profile

        # 监听 TLP-PD 电源模式变化
        while true; do
            while IFS= read -r line; do
                case "$line" in
                    *ActiveProfile*|*'is owned by'*)
                        apply_profile
                        ;;
                esac
            done < <(
                stdbuf -oL gdbus monitor --system \
                    --dest org.freedesktop.UPower.PowerProfiles
            )

            sleep 2
        done
        ;;

    *)
        echo 'Usage: power-refresh.sh [--once|--watch]' >&2
        exit 2
        ;;
esac
