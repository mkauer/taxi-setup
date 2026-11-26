#!/bin/sh

# For the SPS taxi boxes, but I don't think we
# need this for SPS.

# Rewrite some config files (quick fix)
# I'm still trying to figure out why/how busybox is
# overwriting these config files when SPTS TAXI reboots.

# mkauer
version=2026-11-26

### /var/run/resolv.conf
echo -e "domain scint.icecube.southpole.usap.gov" > /var/run/resolv.conf
echo -e "nameserver 10.1.9.7" >> /var/run/resolv.conf
echo -e "nameserver 10.1.9.8" >> /var/run/resolv.conf
cp /var/run/resolv.conf /var/volatile/run/resolv.conf
cp /var/run/resolv.conf /etc/resolv.conf

### /etc/network/interfaces
echo -e "auto lo" > /etc/network/interfaces
echo -e "iface lo inet loopback" >> /etc/network/interfaces
echo -e "auto eth0" >> /etc/network/interfaces
echo -e "iface eth0 inet dhcp" >> /etc/network/interfaces

### /etc/ntp.conf
echo -e "driftfile /etc/ntp.drift" > /etc/ntp.conf
echo -e "logfile  /var/log/ntp.log" >> /etc/ntp.conf
echo -e "server ntp1.icecube.southpole.usap.gov" >> /etc/ntp.conf
echo -e "server ntp2.icecube.southpole.usap.gov" >> /etc/ntp.conf

/etc/init.d/fpgaboot.d restart
#/etc/init.d/udaqdrv.d restart
/etc/init.d/ntpd stop; /usr/bin/killall ntpd; /etc/init.d/ntpd start

