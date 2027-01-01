# DKB = Debain + KDE + BTRFS 


This is Debian 14 "forky" (Testing), featuring the latest KDE Plasma desktop and BTRFS snapshots that let you restore a previous working state if something goes wrong.
 
- Debain + latest packages from forky.
- KDE desktop 6.7.x
- Plasma login manager instead of SDDM.
- 64-bit (Intel+AMD) CPU.
- Removal of Legacy firmwares and non-desktop related drivers. 
- BTRFS with subvolumes: @ mounted at / , @home at /home , @var_log at /var/log , @var_cache at /var/cache , @var_tmp at /var/tmp , @flatpak at /var/lib/flatpak.  
- Timeshift setup.
- GRUB BTRFS for rollback in the boot menu.
- zswap no swap partition.
- Flatpak and Flathub ready.
- Minimal size less than 2gb offline installer .

> **This is a custom, unofficial Debian live build. It is provided as is. Use at your own risk.**

## Download

Get the latest live ISO from the [Releases page](https://github.com/Alwan/dkb/releases/latest).



## build requirements 

`sudo apt install live-build debhelper dpkg-dev fakeroot devscripts`

to build the is do `sudo bash build.sh`

## Credits

- BTRFS setup (grub-btrfs bootable snapshots, Timeshift snapshot hooks and
  Calamares BTRFS layout) and zram swap setup adapted from
  [justaguy butterbian](https://butterbian.org/).

