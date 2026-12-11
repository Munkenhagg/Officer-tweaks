#!/system/bin/sh

MODDIR="${0%/*}"

if [ "$(cat $MODDIR/voltage_crash)" = "0" ]; then
	echo "4 3016000 ++FREQ24_VOLTAGE++" > /sys/power/dvfs_table
	echo "4 2912000 ++FREQ23_VOLTAGE++" > /sys/power/dvfs_table
	echo "4 2808000 ++FREQ22_VOLTAGE++" > /sys/power/dvfs_table
fi;

echo "++FIRST_THERMAL_PASSIVE_THROTTLE_POINT++" > /sys/class/thermal/thermal_zone0/trip_point_1_temp

echo "1" > "$MODDIR/voltage_crash"
