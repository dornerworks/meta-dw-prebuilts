#!/bin/sh
# Add the WiFi configuration
cp -rf /home/root/wpa_supplicant.conf /etc/.
# Insert the WiFi driver
modprobe wilc-sdio
# Bring up the WiFi device
ifconfig wlan0 up
# Run wpa_supplicant for wlan0 with nl80211:
wpa_supplicant -Dnl80211 -iwlan0 -c/etc/wpa_supplicant.conf -B
# Get an IP Address
udhcpc -i wlan0 -t 10 -n
