#!/bin/sh
# /etc/init.d/udaqdrv.d

source /opt/taxi/setupenv.sourceme

case "$1" in 
    start)	/sbin/insmod /opt/taxi/udaq/platform/udaqdrv.ko ;;
    stop)	/sbin/rmmod udaqdrv.ko ;;
    restart)	/sbin/rmmod udaqdrv.ko
		/sbin/insmod /opt/taxi/udaq/platform/udaqdrv.ko ;;
esac
