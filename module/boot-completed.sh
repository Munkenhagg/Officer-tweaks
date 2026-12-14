#!/system/bin/sh

MODDIR="${0%/*}"
echo "0" > "$MODDIR/voltage_crash"

sleep 20

if [ "++ENABLE_THERMAL_TWEAKING" = "1" ]; then
	echo "++COOLING_ACTIVATION_POINT++" > /sys/class/thermal/thermal_zone0/trip_point_0_temp
	echo "++FIRST_THERMAL_THROTTLE_POINT++" > /sys/class/thermal/thermal_zone0/trip_point_1_temp
	echo "++EXTRA_THROTTLE_POINT++" > /sys/class/thermal/thermal_zone0/trip_point_2_temp
fi

su -lp 2000 -c "cmd notification post -S bigtext -t 'Officer-tweaks kernel manager' 'officer_tweaks' 'Successfully applied tweaks'"
