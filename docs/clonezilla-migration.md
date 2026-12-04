# Clonezilla migration

## Goal

Transfer the existing Debian development environment from a 320 GB Seagate mechanical drive to the 480 GB Patriot SSD without reinstalling the OS or losing Athena work, SSH configuration or tooling.

## Migration photographs

![Clonezilla Live boot menu](../images/migration/clonezilla-boot-screen.jpg)

*Clonezilla Live startup menu, photographed during the workflow.*

![Clonezilla image repository selection](../images/migration/clonezilla-image-selection.jpg)

*Migration image repository browser showing `Daedalus-SSD-Migration` and a recovery entry. A selected directory does not by itself establish that a restore operation completed.*

## Recorded sequence

- Prepared Clonezilla Live `3.3.5-3-amd64` media; compared the written media to the source ISO.
- Used a Clonezilla imaging/restoration workflow. A full-disk backup image and key disk structures were reported as checked during the session.
- Confirmed the Patriot destination by device model and capacity before restore. Clonezilla's proportional partition-table option (`-k1`) was recorded.
- Completed restoration, physically installed the Patriot drive and booted Debian.
- Checked the root filesystem, partition expansion, project directory and remote administration.

**Important:** The source report explicitly cautions that exact unrecorded Clonezilla menu choices and unconfirmed backup operations should not be reconstructed as facts. Device names observed while booted into Clonezilla can differ from those in the installed OS.

## Post-migration validation

```bash
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS,MODEL,ROTA
findmnt /
df -hT
```

Recorded state:

```text
sda     447.1G  Patriot Burst Elite 480GB  ROTA=0
sda1    447.1G  ext4  /
/dev/sda1  440G total  11G used  407G available  3% used
```

The root partition began at sector 2048 (1 MiB alignment). Operational file preservation was verified, but **no exhaustive checksum comparison** of the migrated HDD contents was recorded.

## Recovery posture

The original mechanical drive was retained. A disk-image backup and a fully tested independent recovery process are different guarantees; no claim is made here that every possible recovery path was independently tested.
