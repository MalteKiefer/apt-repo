#!/bin/sh
set -e
# AppArmor 3 (Debian 12) cannot parse the profile, so install it only where it works
if [ -e /etc/apparmor.d/abi/4.0 ]; then
  cp /usr/share/zen-browser/apparmor /etc/apparmor.d/zen-browser
  if command -v apparmor_parser >/dev/null 2>&1 && [ -d /sys/kernel/security/apparmor ]; then
    apparmor_parser -r /etc/apparmor.d/zen-browser || true
  fi
fi
