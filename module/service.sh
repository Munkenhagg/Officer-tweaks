#!/system/bin/sh

MODDIR="${0%/*}"

if [ "$(cat $MODDIR/voltage_crash)" = "0" ]; then
	echo "4 3016000 ++FREQ24_VOLTAGE++" > /sys/power/dvfs_table
	echo "4 2912000 ++FREQ23_VOLTAGE++" > /sys/power/dvfs_table
	echo "4 2808000 ++FREQ22_VOLTAGE++" > /sys/power/dvfs_table
	echo "Voltages applied"
else
	echo "Last voltage apply crashed! Not reapplying"
	return 1 2>/dev/null || exit 1
fi;

echo "1" > "$MODDIR/voltage_crash"
