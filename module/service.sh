#!/system/bin/sh

MODDIR="${0%/*}"

if [ "$(cat $MODDIR/voltage_crash)" = "0" ]; then
	echo "4 3016000 1250000" > /sys/power/dvfs_table
	echo "4 2912000 1212500" > /sys/power/dvfs_table
fi;

echo "1" > "$MODDIR/voltage_crash"
