#!/usr/bin/env bash
# dskt-mkdesktop.sh - Automatically creates desktop applications.
# Author: Nicolas Battisti - github.com/eoBattisti
# Date: 2026-07-22
# Version: 0.0.1 (2026-07-22)
# Licence: MIT
# USAGE: 
# 	./dskt-mkdesktop.sh -e <executable_path> -i <icon_path> -n <app_name> -d <app_description> -c <app_comment>
#
# ARGUMENTS:
#   <executable_path> - required - the full path to the executable
#   <icon_path> - required - the full filepath for the icon that will be displayed
#   <app_name> - required - the name you decide for the app
#   <app_description> - required - the app description that you wanna give
#   <app_comments> - required - the app comment that you wanna give
#   <terminal> - optional - if set will set terminal to true
#
# EXAMPLE:
#   ./dskt-mkdesktop.sh -e /path/to/my/executable -i /path/to/my/icon.png -n "my_app_name" -d "my_app_desc" -c "my_app_comment"

dskt_exec_cmd=""
dskt_icon=""
dskt_name=""
dskt_desc=""
dskt_comment=""
dskt_terminal=false

while getopts 'e:i:n:d:c:t' flag; do
	case ${flag} in
		e) dskt_exec_cmd=${OPTARG}
			;;
		i) dskt_icon=${OPTARG}
			;;
		n) dskt_name=${OPTARG}
			;;
		d) dskt_desc=${OPTARG}
			;;
		c) dskt_comment=${OPTARG}
			;;
		t) dskt_terminal=true
			;;
	esac
done

echo "[DSKT MKDESKTOP] e=${dskt_exec_cmd} i=${dskt_icon} n=${dskt_name} d=${dskt_desc} c=${dskt_comment} t=${dskt_terminal}"

dskt_file_location="/tmp/${dskt_name,,}.desktop"

echo "[DSKT MKDESKTOP] Creating .desktop file at: ${dskt_file_location}"
cat > ${dskt_file_location} <<EOF
[Desktop Entry]
Type=Application
Name=${dskt_name}
Comment=${dskt_comment}
Exec=${dskt_exec_cmd}
Icon=${dskt_icon}
Terminal=${dskt_terminal}
EOF

echo "[DSKT MKDESKTOP] Validating desktop file: ${dskt_file_location}"
desktop-file-validate ${dskt_file_location}

echo "[DSKT MKDESKTOP] Installing desktop file: ${dskt_file_location}"
desktop-file-install ${dskt_file_location} --dir="$HOME/.local/share/applications/"
