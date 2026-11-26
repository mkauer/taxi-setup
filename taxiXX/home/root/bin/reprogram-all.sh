#!/bin/sh

# check if field_hub is already running
check=`/home/root/bin/running.sh`
if [ ! -z "$check" ]; then
    echo "ERROR: field_hub or dump_hist is running."
    exit 1
fi

VER=`ls -l /opt/taxi/udaq/firmware/firmware.bin`
VER=${VER##*-> }
echo "Reprogramming with ${VER}"

reprogram $CHANS /opt/taxi/udaq/firmware/firmware.bin

