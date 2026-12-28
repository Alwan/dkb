#!/bin/sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
build_dir="$project_dir/build"
mkdir -p "$build_dir"
source_dir=$(mktemp -d "$build_dir/source.XXXXXX")
trap 'rm -rf -- "$source_dir"' EXIT HUP INT TERM

# Upstream source: a local git clone of grub-btrfs, kept out of git.
upstream="$project_dir/grub-btrfs"
if [ ! -d "$upstream/.git" ]; then
    git clone https://github.com/Antynea/grub-btrfs.git "$upstream"
fi

# Export a clean upstream tree. git archive leaves out the working clone's
# stale debian/ overlay and any leftover build artifacts.
git -C "$upstream" archive --format=tar HEAD | tar -x -C "$source_dir"

# Overlay this repo's packaging onto the source tree.
cp -a "$project_dir/debian" "$source_dir/debian"

# Version the package after the checked-out commit. Idempotent: only bump when
# the top changelog entry does not already carry this version.
version=$(git -C "$upstream" describe --tags --long | sed 's/^v//; s/-g/.git/')
if ! grep -q "(${version}-" "$source_dir/debian/changelog"; then
    cd "$source_dir"
    DEBFULLNAME="Alwan" DEBEMAIL="alwan@code.dal-os.com" \
        dch --newversion "${version}-1" "Build from latest git"
fi

cd "$source_dir"
dpkg-buildpackage -us -uc -b