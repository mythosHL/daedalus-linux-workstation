# Hardware specifications

| Item | Recorded configuration |
| --- | --- |
| Device in SSD photos | Dell Inspiron-branded laptop; exact model not yet confirmed |
| Earlier workstation experiment | Samsung Chromebook 2 XE500C12 (historical development stage; do not assume same physical machine) |
| Reported CPU | Intel Celeron 723, 1.20 GHz, 1 core; cross-check on migrated laptop |
| RAM | Approximately 1.9 GiB usable |
| Original drive | Seagate ST9320325AS, 320 GB HDD |
| Replacement drive | Patriot Burst Elite 480 GB SATA SSD |
| Nominal storage increase | 50% |
| SSD interface | SATA 6 Gb/s supported, negotiated at 3 Gb/s |
| Sector size | 512 bytes logical and physical |
| Boot | Legacy BIOS, DOS/MBR, GRUB |
| Root | ext4 on `/dev/sda1` |
| Reported kernel | `6.6.139-antix.1-amd64-smp` |
| Fallback kernel | `5.10.256-antix.1-amd64-smp` |
| OS at completion | Debian 13.8 Trixie; runit init |

At final validation, the Patriot SSD appeared as a nonrotational `/dev/sda` device with a 447.1 GiB disk size. Root occupied an expanded approximately 440 GiB filesystem. The old CPU and RAM remain performance constraints.

## Useful inventory commands

```bash
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS,MODEL,ROTA
findmnt /
cat /etc/os-release
```

To resolve the hardware identity discrepancy, verify the laptop branding or run `sudo dmidecode -s system-product-name` and `lscpu` on the migrated device.

Device identifiers such as `/dev/sda` can change between boots or attached-drive configurations. Confirm the correct device before any destructive operation.
