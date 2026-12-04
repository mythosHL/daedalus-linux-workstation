# GRUB persistent target correction

## Incident

After restoring Debian onto the Patriot SSD, the machine could boot, but the GRUB package's stored installation target still referenced the **disconnected Seagate HDD**. This could have caused issues during package upgrades or later bootloader reconfiguration.

## Diagnosis

```bash
sudo debconf-show grub-pc | grep install_devices
sudo fdisk -l /dev/sda
sudo grub-probe --target=device /
```

The system used Legacy BIOS with an MBR partition table. The correct GRUB destination was the **whole Patriot disk** (`/dev/sda` at the time), **not the root partition** (`/dev/sda1`).

## Correction performed

```bash
sudo dpkg-reconfigure grub-pc
# In the interactive dialog, select the entire Patriot SSD, not its partition.
sudo debconf-show grub-pc | grep install_devices
sudo grub-probe --target=device /
sudo grub-script-check /boot/grub/grub.cfg
```

The persisted target was updated from a Seagate disk identifier to the Patriot SSD identifier. Root detection returned `/dev/sda1`; GRUB syntax checking produced no error; the current install-failure and empty-target flags were false. A historical failure flag remained true and was documented rather than silently removed. Package upgrade and repeated boots subsequently succeeded.

## Backup caveat

A procedure to back up GRUB files, the partition table and the first 2048 disk sectors was proposed during troubleshooting, but **its completion was not confirmed**. This repository does not present that proposed backup as an accomplished operation.

**Safety:** Never copy these commands to another system assuming `/dev/sda` refers to its correct boot disk; verify actual devices and boot mode first.
