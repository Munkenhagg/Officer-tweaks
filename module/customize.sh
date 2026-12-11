#!/system/bin/sh

device="$(getprop ro.product.device)"
if [ "$device" != beyond0lte ] && [ "$device" != beyond1lte ] && [ "$device" != beyond2lte ]; then
	ui_print "WARNING: possibly unsupported device. Please use at your own risk"
fi
if [ -z "$(getprop ro.hardware && getprop ro.board.platform && getprop ro.product.board | grep "exynos982")" ]; then
	abort "Very highly likely unsupported device. aborting installation."
fi

touch "$MODPATH/voltage_crash"
chmod 0644 "$MODPATH/voltage_crash"
