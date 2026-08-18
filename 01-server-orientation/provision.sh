#!/bin/bash
mkdir -p /opt/.legacy_app_data
echo "FLAG{sysadmin_first_step_completed}" > /opt/.legacy_app_data/config.yml
chown -R root:root /opt/.legacy_app_data
chmod 644 /opt/.legacy_app_data/config.yml
echo "Welcome to srv-app-01. Investigate the environment." > /etc/motd
