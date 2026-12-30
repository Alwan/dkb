# DKB = Debain + KDE + BTRFS 


This is minimal Debian 14 forky (Testing) with latest KDE desktop + BTRFS snapshots for rollback self fixing.  
- Minimal size less than 2gb.
- Debain + latest KDE desktop and kernel available in (Testing).
- 64-bit (Intel+AMD) CPU.
- Legacy firmwares and non-desktop related drivers are removed. 
- BTRFS snapshots + Timeshift for rollback.
- GRUB BTRFS for rollback in the boot menu.
- ZRAM no swap partition.
- Flatpak and Flathub ready.

## Download

Get the latest live ISO from the [Releases page](https://github.com/Alwan/dkb/releases/latest).

## build requirements 

`sudo apt install live-build debhelper dpkg-dev fakeroot devscripts`

to build the is do `sudo bash build.sh`

## Credits

- BTRFS setup (grub-btrfs bootable snapshots, Timeshift snapshot hooks and
  Calamares BTRFS layout) and zram swap setup adapted from
  [justaguy butterbian](https://butterbian.org/).

---

> **This is a custom, unofficial Debian live build —It is provided as-is. Use at your own risk.**
