#!/system/bin/sh

MODDIR="${0%/*}"
echo "0" > "$MODDIR/voltage_crash"

su -lp 2000 -c "cmd notification post -S bigtext -t 'Officier-tweaks kernel manager' 'officer_tweaks' 'Successfully applied tweaks'"
