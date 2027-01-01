#!/usr/bin/env bash
set -e

MIRROR="${MIRROR:-http://mirror.maeen.sa/debian/}"

lb clean
rm -f config/binary config/bootstrap config/chroot config/common config/source
rm -f build.log


echo -e "Configuring live-build..."
lb config \
	--mode debian \
	--distribution forky \
	--architectures amd64 \
	--binary-images iso-hybrid \
	--bootappend-live "boot=live components splash" \
	--archive-areas "main contrib non-free non-free-firmware" \
	--debian-installer none \
	--mirror-bootstrap "$MIRROR" \
	--mirror-chroot "$MIRROR" \
	--mirror-binary "$MIRROR" \
	--updates true \
  --backports false \
	--security true \
	--cache true \
	--apt-recommends false \
  --firmware-binary false \
  --firmware-chroot false


echo -e "Including local grub-btrfs package..."
if ! ls grub-btrfs-package/build/grub-btrfs_*_all.deb >/dev/null 2>&1; then
	(cd grub-btrfs-package && ./build.sh)
fi
rm -f config/packages.chroot/grub-btrfs_*.deb
cp "$(ls -t grub-btrfs-package/build/grub-btrfs_*_all.deb | head -n1)" config/packages.chroot/

echo -e "Building ISO..."

lb build
