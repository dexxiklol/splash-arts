#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Makes previews.zip anew, and with `packer/run.sh splash-arts.zip` also a file with all the pictures themselves.
# The first time, it gets Rattle for that and builds the packer: 40 MB to download, and 150 MB on the disk, all in .rattle.
# It needs Linux on a processor with AVX2, and bubblewrap, curl, git, tar and zstd.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
kit=.rattle
rattle/get.sh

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
