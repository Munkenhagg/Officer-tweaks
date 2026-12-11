#!/system/bin/sh

MODDIR="${0%/*}"

if [ "$(cat $MODDIR/voltage_crash)" = "0" ]; then
	echo "4 3016000 1247000" > /sys/power/dvfs_table
	echo "4 2912000 1225000" > /sys/power/dvfs_table
fi;

echo 80000 > /sys/class/thermal/thermal_zone0/trip_point_1_temp

echo "1" > "$MODDIR/voltage_crash"
