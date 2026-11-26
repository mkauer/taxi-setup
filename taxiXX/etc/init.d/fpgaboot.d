#!/bin/sh
# /etc/init.d/fpgaboot.d

source /opt/taxi/setupenv.sourceme

case "$1" in 
    start)	/opt/taxi/bin/fpgainit -f /opt/taxi/firmware/defaultFirmware.bit ;;
    restart)	/opt/taxi/bin/fpgainit -f /opt/taxi/firmware/defaultFirmware.bit ;;
    stop)	;;
esac
