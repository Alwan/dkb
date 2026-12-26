#!/usr/bin/env bash
set -e

lb clean noauto
rm -f config/binary config/bootstrap config/chroot config/common config/source
rm -f build.log


echo -e "Configuring live-build..."
lb config noauto \
	--mode debian \
	--distribution forky \
	--architectures amd64 \
	--binary-images iso-hybrid \
	--archive-areas "main contrib non-free non-free-firmware" \
	--debian-installer live \
	--debian-installer-gui true \
	--bootappend-live "boot=live components" \
    --mirror-bootstrap "http://mirror.maeen.sa/debian/" \
	--mirror-chroot "http://mirror.maeen.sa/debian/" \
	--mirror-binary "http://mirror.maeen.sa/debian/" \
	--updates true \
    --backports true \
	--security true \
	--cache true \
	--apt-recommends false \
    --firmware-binary false \
    --firmware-chroot false


echo -e "Building ISO..."
lb build
