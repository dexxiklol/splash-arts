#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Makes previews.zip anew, and with `packer/run.sh splash-arts.zip` also a file with all the pictures themselves.
# The first time, it gets Rattle for that and builds the packer: 40 MB to download, and 150 MB on the disk, all in .rattle.
# It needs Linux on a processor with AVX2, and bubblewrap, curl, git, tar and zstd.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
commit=3237c1496bb7566637d2bacf51c67d8c984d4e56
kit=.rattle
mkdir -p $kit

if [ ! -x $kit/rattle ]; then
    # Rattle is published as source only. This is a build of it by somebody else, with the hash that others got from builds
    # of their own: github.com/anthropics/rattle/issues/13
    curl -fL --progress-bar --proto '=https' --retry 3 -o $kit/archive \
        https://github.com/Abreto/rattle-prebuilt/releases/download/build-${commit::9}/rattle-${commit::9}-x86_64-linux.tar.zst
    echo "fcec0b030477421eee3fcfed62a8ffec79705e6d007699c8fb0bc8937a4d7d55  $kit/archive" | sha256sum --check --quiet
    tar --zstd -xf $kit/archive -C $kit --no-same-owner
    rm $kit/archive
fi

if [ ! -d $kit/library ]; then
    rm -rf $kit/source && git init -q $kit/source
    git -C $kit/source remote add origin https://github.com/anthropics/rattle
    git -C $kit/source sparse-checkout set --no-cone /rattle/library
    git -C $kit/source -c http.postBuffer=8388608 fetch -q --depth 1 --filter=blob:none origin $commit
    git -C $kit/source -c http.postBuffer=8388608 -c advice.detachedHead=false checkout -q FETCH_HEAD
    mv $kit/source/rattle/library $kit/library
    rm -rf $kit/source
fi

if [ ! -x $kit/packer ] || [ -n "$(find packer -newer $kit/packer -print -quit)" ]; then
    crates=()
    for it in core os,core access,core,os heap,core,access,os global,core alloc,core,global std,core,access,alloc,global,heap,os; do
        crates+=("${it%%,*}=/rattle/library/${it%%,*}/src/lib.rt${it#"${it%%,*}"}")
    done
    # The compiler is a preview, so it runs in a sandbox: with no network, and nothing in sight but these two folders.
    bwrap --unshare-all --die-with-parent --new-session --clearenv --proc /proc --dev /dev --tmpfs /tmp \
        --ro-bind packer /packer --bind $kit /rattle --chdir / \
        /rattle/rattle build --unproved -O3 --threads "$(nproc)" --crate-name packer --output /rattle/packer \
        --library-crates core,os,access,heap,global,alloc,std "${crates[@]}" packer=/packer/main.rt,core,std
fi
$kit/packer "$@"
