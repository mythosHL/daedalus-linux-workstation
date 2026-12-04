#!/usr/bin/env bash
# Daedalus: read-only system inventory and service-health snapshot.
# Safe to run without root; privileged checks may be skipped.
set -u
section() { printf '\n=== %s ===\n' "$1"; }
try() { if command -v "$1" >/dev/null 2>&1; then "$@" || true; else printf 'Skipped: %s not installed\n' "$1"; fi; }
section 'Identity and uptime'
try hostname
try uptime
section 'Operating system'
if [ -r /etc/os-release ]; then grep -E '^(PRETTY_NAME|VERSION)=' /etc/os-release; fi
try uname -r
section 'Storage and mounts'
try lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS,MODEL,ROTA
try df -hT /
try findmnt /
section 'Memory and swap'
try free -h
try swapon --show
try zramctl
section 'Runit services (if available)'
if command -v sv >/dev/null 2>&1; then
  for svc in chrony cron ssh connman dbus avahi-daemon; do
    printf '%s: ' "$svc"
    sv status "$svc" 2>&1 || true
  done
else
  echo 'Skipped: sv not installed'
fi
section 'Time synchronization'
try chronyc tracking
section 'Network interfaces and routing'
try ip -br addr
try ip route
section 'Prometheus DNS resolution (optional)'
if command -v getent >/dev/null 2>&1; then getent hosts prometheus.local || echo 'Not resolved'; fi
section 'Complete'
