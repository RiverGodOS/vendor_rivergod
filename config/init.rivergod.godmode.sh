#!/system/bin/sh
# RiverGod OS - God Mode Boot Script
# Применяется из init.rivergod.rc при boot_completed
# Восстанавливает God Mode если был включён до перезагрузки

PREFS_DIR="/data/data/com.rivergod.settings/shared_prefs"
GOD_MODE_PREF="$PREFS_DIR/god_mode.xml"

# Читаем состояние God Mode из SharedPreferences
is_god_mode_enabled() {
    if [ -f "$GOD_MODE_PREF" ]; then
        grep -q 'name="enabled" value="true"' "$GOD_MODE_PREF"
        return $?
    fi
    return 1
}

# Snapdragon 855 (msmnile) CPU paths
apply_god_mode() {
    log -t RiverGod "God Mode: applying performance settings..."

    # CPU: все ядра в performance mode
    for cpu in 0 1 2 3 4 5 6 7; do
        GOV="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_governor"
        if [ -f "$GOV" ]; then
            echo performance > "$GOV"
        fi
    done

    # CPU Silver (0-3): max 1785600
    for cpu in 0 1 2 3; do
        MAX="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_max_freq"
        MIN="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_min_freq"
        [ -f "$MAX" ] && echo 1785600 > "$MAX"
        [ -f "$MIN" ] && echo 1000000 > "$MIN"
    done

    # CPU Gold (4-6): max 2419200
    for cpu in 4 5 6; do
        MAX="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_max_freq"
        MIN="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_min_freq"
        [ -f "$MAX" ] && echo 2419200 > "$MAX"
        [ -f "$MIN" ] && echo 1200000 > "$MIN"
    done

    # CPU Prime (7): max 2841600
    [ -f /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq ] && \
        echo 2841600 > /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq
    [ -f /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq ] && \
        echo 1200000 > /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq

    # GPU Adreno 640: performance governor + max freq
    GPU_GOV="/sys/class/kgsl/kgsl-3d0/devfreq/governor"
    GPU_MAX="/sys/class/kgsl/kgsl-3d0/devfreq/max_freq"
    GPU_MIN="/sys/class/kgsl/kgsl-3d0/devfreq/min_freq"
    GPU_PWR="/sys/class/kgsl/kgsl-3d0/max_pwrlevel"

    [ -f "$GPU_GOV" ] && echo performance > "$GPU_GOV"
    [ -f "$GPU_MAX" ] && echo 585000000 > "$GPU_MAX"
    [ -f "$GPU_MIN" ] && echo 400000000 > "$GPU_MIN"
    [ -f "$GPU_PWR" ] && echo 0 > "$GPU_PWR"

    # Thermal throttling off (только freq limit, не safety)
    for zone in 0 1 2 3; do
        ZPATH="/sys/class/thermal/thermal_zone${zone}/mode"
        [ -f "$ZPATH" ] && echo disabled > "$ZPATH"
    done

    [ -f /sys/module/msm_thermal/parameters/enabled ] && \
        echo N > /sys/module/msm_thermal/parameters/enabled
    [ -f /sys/module/msm_thermal/core_control/enabled ] && \
        echo 0 > /sys/module/msm_thermal/core_control/enabled

    # Sched boost
    [ -f /proc/sys/kernel/sched_boost ] && echo 1 > /proc/sys/kernel/sched_boost

    # Kernel God Mode sysfs interface (если загружен модуль)
    [ -f /sys/rivergod/god_mode ] && echo 1 > /sys/rivergod/god_mode

    log -t RiverGod "God Mode: ACTIVE"
}

restore_normal() {
    log -t RiverGod "God Mode: restoring normal settings..."

    # CPU schedutil
    for cpu in 0 1 2 3 4 5 6 7; do
        GOV="/sys/devices/system/cpu/cpu${cpu}/cpufreq/scaling_governor"
        [ -f "$GOV" ] && echo schedutil > "$GOV"
    done

    # Thermal обратно
    for zone in 0 1 2 3; do
        ZPATH="/sys/class/thermal/thermal_zone${zone}/mode"
        [ -f "$ZPATH" ] && echo enabled > "$ZPATH"
    done

    [ -f /sys/module/msm_thermal/parameters/enabled ] && \
        echo Y > /sys/module/msm_thermal/parameters/enabled

    [ -f /proc/sys/kernel/sched_boost ] && echo 0 > /proc/sys/kernel/sched_boost

    log -t RiverGod "God Mode: NORMAL mode restored"
}

# ── Главная логика ─────────────────────────────────────────────────────────────

log -t RiverGod "Boot script started"

if is_god_mode_enabled; then
    log -t RiverGod "God Mode was enabled before reboot — restoring..."
    apply_god_mode
else
    restore_normal
fi

exit 0
