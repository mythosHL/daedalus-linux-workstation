# Daedalus | Linux Workstation Modernization

**Mythos Homelab** · Hardware migration · Debian Linux administration · Recovery and validation

Daedalus is a repurposed Linux development and recovery workstation for the Mythos Homelab, including the Athena embedded assistant project. Earlier development explored a Samsung Chromebook 2; the December SSD-installation photos show a **Dell Inspiron**-branded computer. The exact model of the migrated machine has not yet been independently verified. In December 2026, I replaced its mechanical hard drive with a **Patriot Burst Elite 480 GB SATA SSD**, migrated the existing system with Clonezilla, repaired a stale GRUB installation target, upgraded Debian, restored persistent services and validated the result.

## At a glance

| Component | Final configuration |
| --- | --- |
| Migrated machine | Dell Inspiron branding visible in photos; exact model to verify |
| Reported CPU / memory | Intel Celeron 723 @ 1.20 GHz (single core) / 1.9 GiB usable RAM; recheck against migrated hardware |
| Storage | Patriot Burst Elite 480 GB SSD (replacing Seagate 320 GB HDD) |
| Operating system | Debian 13.8 Trixie with runit |
| Boot | Legacy BIOS, MBR and GRUB |
| Filesystem | ext4, `/dev/sda1` |
| Development role | Athena ARM builds, ADB recovery, SSH and homelab administration |

## Results

- Migrated Debian and preserved development tools, Athena project files and SSH credentials without reinstalling the OS.
- Expanded the root filesystem: **440 GiB total, 11 GiB used, 407 GiB available** at final validation.
- Recorded **264 MB/s sequential read** and **222 MB/s sequential write** on the new SSD. **No benchmark of the original HDD was recorded**, so a measured before/after speedup cannot be claimed.
- SMART overall health **PASSED**; extended test completed without error.
- Corrected GRUB's persisted installation target from the removed Seagate HDD to the Patriot SSD.
- Validated runit services, time synchronization, `.local` name resolution and connectivity to Prometheus.

## Upgrade photos

The images below are from the user-recorded upgrade process. The SSD package's serial-number label has been blurred for public sharing.

| Replacement storage | Physical access |
| --- | --- |
| ![Patriot Burst Elite 480 GB SSD package](images/hardware/patriot-burst-elite-480gb.jpg) | ![Open Dell Inspiron-branded laptop during drive replacement](images/hardware/daedalus-drive-bay-open.jpg) |

| Clonezilla boot | Image repository selection |
| --- | --- |
| ![Clonezilla Live boot menu](images/migration/clonezilla-boot-screen.jpg) | ![Clonezilla image repository selection](images/migration/clonezilla-image-selection.jpg) |

## Documentation

| Topic | File |
| --- | --- |
| Device and hardware | [Hardware specifications](docs/hardware-specifications.md) |
| Earlier Chromebook work | [Historical experimentation](docs/early-chromebook-work.md) |
| Physical replacement | [SSD installation](docs/ssd-installation.md) |
| Migration and filesystem | [Clonezilla migration](docs/clonezilla-migration.md) |
| Bootloader repair | [GRUB recovery](docs/grub-recovery.md) |
| Performance methodology and results | [SSD benchmarks](benchmarks/2026-12-02-ssd-baseline.md) |
| System and networking verification | [System validation](docs/system-validation.md) |
| Troubleshooting | [Incident register](docs/troubleshooting.md) |
| Read-only operational checks | [`health-check.sh`](scripts/health-check.sh) |
| How to publish | [GitHub publishing guide](docs/publishing.md) |

## Run the diagnostic helper

```bash
bash scripts/health-check.sh
```

The helper is **read-only** and uses common Linux utilities. It will not install packages, modify disk settings, or restart services. Some optional checks may be skipped if utilities are unavailable.

## Engineering considerations

The older SATA link negotiated at 3.0 Gb/s, limiting sequential throughput. The CPU and RAM were not upgraded. During the migration, a GRUB package configuration retained an old physical-disk target despite the new disk already booting; this is why post-migration validation matters beyond a successful first boot.

This repository is a **technical case study**, not a system backup or disk image. It intentionally excludes keys, credentials, disk images, hardware serial numbers and private network details. Configuration examples must be reviewed before being applied to other machines.

## Open verification items

**Hardware identity:** The initial device notes and photos do not agree. The photos show Dell Inspiron branding; the earlier Chromebook 2 model appears to belong to a different development stage. Confirm the migrated machine's exact model via its BIOS label or `sudo dmidecode -s system-product-name` before adding a definitive model number.

The first unattended weekly TRIM run had not yet been observed; a `libdvd-pkg` hook warning remained under investigation; independent backups and exhaustive file checksums were not confirmed. No original-HDD throughput baseline was measured. See the detailed report entries for scope and limitations.

## Related Mythos Homelab projects

- [Prometheus AI Assistant](https://github.com/mythosHL/prometheus-ai-assistant) — Raspberry Pi backend and monitoring.
- Athena — repurposed Echo Dot embedded assistant (repository not assumed published).

## Project status

**SSD migration and system stabilization validated** on December 2–3, 2026. This repository package was assembled from the recorded technical report; it has **not** been pushed to GitHub or deployed to Daedalus automatically.
