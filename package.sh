#!/system/bin/sh

if ! command -v zip > /dev/null 2>&1; then
	echo "zip not installed, please install it"
	exit 1
fi

cd module
zip -r ../officer-tweaks.zip *
