#!/system/bin/sh
# ======================================================================
#  VDANTIROOT-SUSFS  ::  SUSFS definitions
#  The SUSFS definitions (and only those) extracted from a larger private
#  module, shared standalone as a reference.
#
#  Copyright (C) 2026  VD171
#  SPDX-License-Identifier: MIT
#
#  Free software under the MIT License.
#
#  SUSFS (LKM)    : inforcqb/susfs4ksu-lkm https://github.com/inforcqb/susfs4ksu-lkm
#  BRENE (alt)    : https://github.com/rrr333nnn333/BRENE https://t.me/rrr333nnn333updates
#
#  Site           : https://vd171.ru
#  Site           : https://vd.priv8.ru
#  Site           : https://vd171.github.io/VD-Modules/
#  Source         : https://github.com/VD171/vdantiroot-susfs
#  GitHub         : @VD171 https://github.com/VD171
#  XDA-Developers : @VD171 https://xdaforums.com/m/vd171.4699873/
#  Telegram       : @VD_Priv8 https://t.me/VD_Priv8
#  Channel        : @Priv8_VD https://t.me/Priv8_VD
#  Discord        : @VD.Priv8 https://discord.com/users/1296831918989639721
#  E-mail         : vd.priv8@pm.me
# ======================================================================

#2026-10-20
VD_VERSAO=95

SUSFS_BIN="$BIN/ksu_susfs"
SUSFS_IFACE=""

susfs() {
    [ -z "$SUSFS_IFACE" ] && {
        if [ -e /proc/susfs_path ]; then SUSFS_IFACE=lkm
        elif "$SUSFS_BIN" show version >/dev/null 2>&1; then SUSFS_IFACE=classic
        else SUSFS_IFACE=none; fi
    }
    case "$SUSFS_IFACE" in
        classic) "$SUSFS_BIN" "$@" ;;
        lkm)     _susfs_lkm "$@" ;;
        *)       return 0 ;;
    esac
}

_susfs_lkm() {
    case "$1" in
        add_sus_path|add_sus_path_loop)           [ -n "$2" ] && echo "add $2" > /proc/susfs_path 2>/dev/null ;;
        add_sus_kstat_statically)                 echo "$*" > /proc/susfs_kstat 2>/dev/null ;;
        set_sdcard_root_path|set_android_data_root_path) : ;;
        *)                                        "$SUSFS_BIN" "$@" ;;
    esac
}

rm -f /data/adb/susfs_umount_for_zygote_system_process
susfs add_sus_path_loop /system/addon.d
susfs add_sus_path /system/addon.d
susfs add_sus_path /vendor/bin/install-recovery.sh
susfs add_sus_path /system/bin/install-recovery.sh
susfs add_sus_path /debug_ramdisk
susfs add_sus_path /system/vendor/bin/install-recovery.sh
for device in $(ls -Ld /proc/fs/jbd2/loop*8 | sed 's|/proc/fs/jbd2/||; s|-8||'); do
    susfs add_sus_path /proc/fs/jbd2/${device}-8
    susfs add_sus_path /proc/fs/ext4/${device}
done
susfs enable_avc_log_spoofing 1
# Hide every installed module's Zygisk library from memory maps. Generic: it
# covers whatever Zygisk modules you run, with no per-module list to maintain.
for so in /data/adb/modules/*/zygisk/*.so; do
    [ -e "$so" ] && susfs add_sus_map "$so"
done
# Do NOT hide stock resources: paths and fonts that a factory device also has are expected to be
# there, so hiding a path that should be there is itself a trace. Only hide what you inject.
# ReZygisk shared libraries.
susfs add_sus_map /data/adb/rezygisk/lib/libzygisk.so
susfs add_sus_map /data/adb/rezygisk/lib64/libzygisk.so
for i in $(ls /data/local/tmp); do
    susfs add_sus_path_loop "/data/local/tmp/$i"
done
for n in 0 1 2 3 4 5; do susfs add_sus_path_loop "/dev/pts/$n"; done
susfs add_sus_kstat_statically /data/local/tmp 100 default default 4096 default default default default default default 8 4096
# The command was renamed between versions, and the tool exits 0 even for an unknown one: pick by its help text.
case "$("$SUSFS_BIN" 2>&1)" in
    *hide_sus_mnts_for_non_su_procs*) susfs hide_sus_mnts_for_non_su_procs 1 ;;
    *)                                susfs hide_sus_mnts_for_all_procs 1 ;;
esac

susfs set_sdcard_root_path /sdcard
susfs set_android_data_root_path /sdcard/Android/data
susfs set_sdcard_root_path /sdcard
susfs set_android_data_root_path /sdcard/Android/data
for i in $(ls /sdcard/Android/data); do
    susfs add_sus_path /sdcard/Android/data/${i}
done
susfs add_sus_path /sdcard/Fox
susfs add_sus_path /sdcard/MT2
susfs add_sus_path /sdcard/TWRP
susfs add_sus_path /sdcard/OhMyFont
susfs add_sus_path /sdcard/AppManager
susfs add_sus_path /storage/emulated/TWRP

# Reconcile the MediaStore after hiding /sdcard paths: a path hidden via sus_path shows up as
# listed-but-ENOENT in the media index (the scanner, blinded by sus_path, gets ENOENT) = a tell.
# Re-scanning prunes the stale entries so the hidden path leaves no trace in the gallery/MediaStore.
# Safe no-op where 'content' is unavailable.
content call --uri content://media/external --method scan_volume --arg external_primary >/dev/null 2>&1

case "$SUSFS_IFACE" in lkm|classic)
    i=0; while [ $i -lt 60 ]; do
        sleep 1
        susfs add_sus_path /system/addon.d
        i=$((i+1))
    done
esac
