#!/bin/sh
# /etc/init.d/fpgaconfig.d

source /opt/taxi/setupenv.sourceme

case "$1" in 
    start)
	#####   /home/root/daq/scripts/start_Radio_007.sh ;;
	####   /home/root/daq/scripts/start_Radio_008_2024-03-21.sh ;;
	###   /home/root/daq/scripts/start_Radio_009_20260303.sh ;;
	##   /home/root/daq/scripts/start_Radio_010_20260629.sh ;;
	#   /home/root/daq/scripts/start_Radio_011_20260714.sh ;;
	/home/root/daq/scripts/start_Radio_012_20260731.sh ;;
    
    restart)	
	#####   /home/root/daq/scripts/start_Radio_007.sh ;;
	####   /home/root/daq/scripts/start_Radio_008_2024-03-21.sh ;;
	###   /home/root/daq/scripts/start_Radio_009_20260303.sh ;;
	##   /home/root/daq/scripts/start_Radio_010_20260629.sh ;;
	#   /home/root/daq/scripts/start_Radio_011_20260714.sh ;;
	/home/root/daq/scripts/start_Radio_012_20260731.sh ;;
    
    stop)  ;;
esac
