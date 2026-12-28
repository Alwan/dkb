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
	--archive-areas "main contrib non-free non-free-firmware" \
	--debian-installer none \
	--mirror-bootstrap "$MIRROR" \
	--mirror-chroot "$MIRROR" \
	--mirror-binary "$MIRROR" \
	--updates true \
    --backports true \
	--security true \
	--cache true \
	--apt-recommends false \
    --firmware-binary false \
    --firmware-chroot false


echo -e "Building ISO..."

lb build
