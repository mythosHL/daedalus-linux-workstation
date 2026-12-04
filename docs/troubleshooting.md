# Troubleshooting and incident register

| Incident | Symptom | Resolution / status |
| --- | --- | --- |
| Clock discrepancy | APT security `InRelease` was not yet valid | Installed/activated Chrony, synchronized time and RTC; updates resumed |
| GRUB stale target | GRUB package still referenced removed Seagate HDD | Reconfigured `grub-pc` to target entire Patriot SSD; verified syntax and repeated boots |
| Chrony startup | Chrony not running after reboot | Added and enabled a foreground-supervised native runit service |
| `.local` resolution | `prometheus.local` failed to resolve | Restored Avahi, installed diagnostic utility and checked NSS/mDNS |
| Avahi persistence | Service inactive after reboot | Enabled existing runit service and verified after reboot |
| Anacron status | Reported down after one-shot execution | Confirmed intentional one-shot behavior; no unnecessary fix |
| `libdvd-pkg` hook | Warning during package operation | Deferred; subsequent `apt-get check` and `dpkg --audit` passed |

## Lessons learned

1. A successful clone and first boot do **not** prove bootloader package configuration is correct.
2. Debian installations with **runit** should not be managed as though `systemd` is PID 1.
3. Clock integrity affects package repository trust and update availability.
4. Local network reachability and multicast DNS discovery are separate checks.
5. Distinguish a service's intentionally finished one-shot behavior from a failing daemon.
6. State limitations explicitly: no original-HDD speed measurement, no exhaustive file checksums and no confirmed unattended TRIM run.
