#!/bin/sh
# Builds the Apple TV, iPhone and iPad video player (MPVUI 0.11.0) without its GPL parts, which leaves it under the LGPL, version 3.
#   sh tvos/player/build.sh FOLDER     needs about 4 GB, and downloads about 550 MB
# Needs Xcode 27.3, Python 3.10 or later, and nasm 3.02 and glslc (part of shaderc) in the path. The patch names the exact
# versions it was made with, and the build stops if yours differ: change them in Build/Inputs.lock.json.
# The patch drops Samba and the GPL parts of FFmpeg and mpv, and matches the build to Xcode 27.3.
# FOLDER must not exist yet.
set -e
command -v glslc >/dev/null || { echo "Install glslc first. It is part of shaderc."; exit 1; }
[ -n "$1" ] || { sed -n '2,8p' "$0"; exit 1; }
here=$(cd "$(dirname "$0")" && pwd)
mkdir "$1"; cd "$1"
curl -fL https://codeload.github.com/LePips/MPVUI/tar.gz/refs/tags/0.11.0 | tar xz --strip-components=1
patch -p1 < "$here/no-gpl.patch"
export MPVBUILD_TOOLS="$(dirname "$(command -v glslc)")"
python3 Build/mpvbuild doctor --bootstrap
python3 Build/mpvbuild build --slices tvos,tvsimulator,ios,isimulator --arch arm64
cp .build/mpvbuild/candidates/dev/*/Libmpv.xcframework.zip "$here/MPVUI/"
echo "Done. Lampfin's next build uses this player."
