# Physical SSD installation

**Date:** December 2, 2026  
**Device:** Dell Inspiron-branded laptop shown in the installation photographs (exact model unverified)  
**Replacement:** Patriot Burst Elite 480 GB SATA SSD

## Installation photographs

![Patriot Burst Elite 480 GB replacement SSD](../images/hardware/patriot-burst-elite-480gb.jpg)

*Selected storage: Patriot Burst Elite, 480 GB, SATA III, 2.5-inch form factor. Package's unit serial number is obscured in this publication.*

![Laptop opened during drive-bay access](../images/hardware/daedalus-drive-bay-open.jpg)

*Chassis opened during drive access; the machine shows Dell Inspiron branding in the photograph series. This image does not independently establish that the SSD had already been installed.*

## Recorded procedure

1. Prepared Clonezilla Live migration media and checked the written USB against the downloaded ISO using `cmp`.
2. Removed the laptop chassis screws to access the original mechanical drive.
3. Encountered access difficulty around the keyboard assembly while opening the machine.
4. Replaced the original Seagate drive with the Patriot SSD.
5. Reassembled the chassis and booted the machine.
6. Confirmed that the replacement disk was detected and restored Debian booted.

This is a **historical case study**, not a disassembly guide. The contemporaneous record does not establish every screw location or connector sequence; those details have deliberately not been fabricated. Physical installation photos can be added to `images/` after selection and redaction.

## Outcome

The Patriot SSD was recognized as the system disk; storage identification later reported `ROTA=0`. The original HDD was retained as an additional recovery option. Further validation was required for GRUB's stored target and service persistence.
