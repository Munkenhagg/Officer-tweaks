# Officer-tweaks

- Performance tweaks for samsung devices with exynos 982x chips

## REQUIREMENTS

- **KernelSU, or a fork of it**

For undervolt for top frequencies, you will need a kernel that unlocks the 3 top, normally locked frequencies

To make sure thermal limits are writable at runtime on your version, try writing to `/sys/class/thermal/thermal_zone0/trip_point_1_temp`

## Configuratiom

Edit `module/config.rkv` to configure it, it is simply "name value" to set values.

## Installation

to install the module, first run the `package.sh` script, move the output file to somewhere accessible by the root manager, then install.


