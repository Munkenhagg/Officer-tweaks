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
echo "0" > "$MODPATH/voltage_crash"

while read -r name value; do
	case "$name" in
		''|\#*) continue ;;
	esac
	ui_print "CONFIG ${name} SET TO ${value}"
	sed -i "s/++$name++/$value/g" "$MODPATH/service.sh" "$MODPATH/boot-completed.sh"
done < "$MODPATH/config.rkv"
mkdir -p "$MODPATH/info"
mv "$MODPATH/config.rkv" "$MODPATH/info/built_with_config"
