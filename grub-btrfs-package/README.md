# grub-btrfs-package

Packaging files for [grub-btrfs](https://github.com/Antynea/grub-btrfs).

## Requirements

```bash
sudo apt install debhelper dpkg-dev fakeroot git devscripts
```

## Build

```bash
./build.sh
```

`build.sh` clones upstream grub-btrfs into `./grub-btrfs` (skipped when it
already exists), exports the checked-out commit, overlays this repo's `debian/`,
versions the changelog after that commit, and runs
`dpkg-buildpackage -us -uc -b`. The `.deb`, `.buildinfo`, and `.changes` land in
`./build/`.

To build a newer commit, update the clone first:

```bash
git -C grub-btrfs pull --ff-only
./build.sh
```