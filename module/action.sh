#!/system/bin/sh

MODDIR="${0%/*}"

ui_print() {
	echo "$1"
}

echo "Reapplying values..."

. "$MODDIR/service.sh"
. "$MODDIR/boot-completed.sh"

echo "Values reapplied."
