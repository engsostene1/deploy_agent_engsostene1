#!/bin/bash
#This is   the script for our student  tracker

#A reader is asked to enter project number (it is treated as a string)
read -r -p "Enter your project number: " number

#we set SIGINT signal trap to archive the current project, remove the incomplete directory, and exit safely after the archive is created.
trap 'zip -r "attendance_tracker_${number}_archive.zip" "attendance_tracker_$number" && rm -rf attendance_tracker_$number; exit' SIGINT

#directory architecture that is creating directories that will contain copied data
mkdir -p attendance_tracker_$number
mkdir -p "attendance_tracker_$number/Helpers/"
mkdir -p "attendance_tracker_$number/reports/"

#We will copy the original files into the correct directories created above

cp assets.csv "attendance_tracker_$number/Helpers"
cp config.json "attendance_tracker_$number/Helpers/"
cp reports.log "attendance_tracker_$number/reports/"
cp attendance_checker.py "attendance_tracker_$number"

#dynamic configuration to make sure user changes threshold by choice.
read -r -p "Do you want to update your threshold (y/n): " choice
if [ "$choice" = 'y' ]; then
	read -r -p "Enter new warning threshold value (default 75): " warning
	read -r -p "Enter new failure threshold value (default 50): " failure

	#sed purpose is to find and replace values inside config.json automatically. 
	sed -i "s/75/$warning/g" "attendance_tracker_$number/Helpers/config.json"
	sed -i "s/50/$failure/g" "attendance_tracker_$number/Helpers/config.json"
	echo "Thresholds updated warning: ${warning}%, Failure: ${failure}% "
else 
	echo "Thresholds remain at their defaults - warning:75%, Failure:50%"
fi

#Python version check: this is to check if python is available using if statement
if python3 --version; then
	PYTHON_VER=$(python3 --version)
	echo "Wow python is installed , version= ${PYTHON_VER}"
else
	echo "Python3 is not installed on this device"
	echo "Please install python3 before proceeding"
fi
