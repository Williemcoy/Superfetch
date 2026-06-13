#!/bin/bash
CONFIG_FILE="${HOME}/.config/superfetch/config.sh"
#checks for config file
if [[ ! -f "$CONFIG_FILE" ]]; then
	echo "The config was unable to be found. If you have no config, or if it was recently deleted, you may want to reinstall SUPERFETCH. Please keep in mind we are on version 1.0, so there may be problems."
	exit 1
fi
# defines the config as the source for the configuration
source "$CONFIG_FILE"
# looks for data
user=$(whoami)
hostname=$(hostname)
kernel=$(uname -s)
currentprograms=$(ps aux --sort=-%mem | head -3 | column -t)
ramuse=$(free -h)
memory=$(free -m)
distro=$(grep "^NAME=" /etc/os-release | cut -d '"' -f2)

show_ascii() {
	if [[ "$SHOW_ASCII" == "true" ]]; then
		cat << 'ASCIIEOF'
     /---------   |----------
     |            |
     |            |
     |            |
     ----------   |==========
               |  |
	       |  |
	       |  |
     ----------   |          
     SUPERFETCH v1.0
ASCIIEOF
	fi
}

#initiates ASCII art
show_ascii

[[ "$SHOW_USER" == "true" ]] && echo "<<><><>User:<><><><><>" && echo "$user"
[[ "$SHOW_HOSTNAME" == "true" ]] && echo "<><><><Hostname:<><><><><" && echo "$hostname"
[[ "$SHOW_KERNEL" == "true" ]] && echo "<><><><><<>Kernel:<><><><" && echo "$kernel"
[[ "$SHOW_RUNNINGPROGRAMS" == "true" ]] && echo "<><><><>Running:<><><><><>" && echo "$currentprograms"
[[ "$SHOW_RAM" == "true" ]] && echo "<><><>Usage, Ram:<><><><>" && echo "$ramuse"
[[ "$SHOW_MEMORY" == "true" ]] && echo "<><><>Usage, Memory:<><><><>" && echo "$memory"
[[ "$SHOW_DISTRO" == "true" ]] && echo "<><><><><>Distro:<><><><><>" && echo "$distro"
