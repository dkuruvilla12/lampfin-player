#!/bin/bash
# Builds mpv and FFmpeg for Fire TV without their GPL parts, on a Mac: sh build.sh EMPTY_FOLDER ANDROID_NDK_R30_FOLDER
# The versions are the ones libmpv-android 1.1.0 names. Needs meson, ninja, nasm, gperf, pkg-config, python3 and the unpacked NDK r30 (30.0.16248370).
set -e
here=$(cd "$(dirname "$0")" && pwd); ndk=$(cd "$2" && pwd); mkdir -p "$1"; cd "$1"; D=$PWD
git clone -q --depth 1 --branch v1.1.0 https://github.com/jarnedemeulemeester/libmpv-android.git src
git -C src apply "$here/no-gpl.patch"
python3 -m venv venv; venv/bin/pip -q install jinja2 jsonschema; export PATH=$D/venv/bin:$PATH
cd src/buildscripts; . include/depinfo.sh; mkdir -p deps sdk/bin sdk/android-sdk-linux/ndk; ln -s "$ndk" sdk/android-sdk-linux/ndk/$v_ndk
# Stand-ins for GNU tools: sed with a trailing -i, and an install that skips /dev/null.
printf '#!/bin/bash\nif [ "${@: -1}" = "-i" ]; then exec /usr/bin/sed -i "" "${@:1:$#-1}"; fi\nexec /usr/bin/sed "$@"\n' > sdk/bin/gsed
printf '#!/bin/bash\nfor a in "$@"; do [ "$a" = /dev/null ] && exit 0; done\nexec /usr/bin/install "$@"\n' > sdk/bin/install
chmod +x sdk/bin/*
cd deps
c() { git clone -q --depth 1 --branch "$1" --recurse-submodules "$2" "$3"; }
t() { mkdir "$2"; curl -sfL "$1" | tar xz -C "$2" --strip-components=1; }
c v$v_mbedtls https://github.com/Mbed-TLS/mbedtls.git mbedtls
c $v_dav1d https://code.videolan.org/videolan/dav1d.git dav1d
c n$v_ffmpeg https://github.com/FFmpeg/FFmpeg.git ffmpeg
c VER-$v_freetype https://gitlab.freedesktop.org/freetype/freetype.git freetype
c v$v_fribidi https://github.com/fribidi/fribidi.git fribidi
c $v_harfbuzz https://github.com/harfbuzz/harfbuzz.git harfbuzz
c v$v_libxml2 https://gitlab.gnome.org/GNOME/libxml2.git libxml2
c $v_fontconfig https://gitlab.freedesktop.org/fontconfig/fontconfig.git fontconfig
c v$v_libplacebo https://code.videolan.org/videolan/libplacebo.git libplacebo
c v$v_mpv https://github.com/mpv-player/mpv.git mpv
# Three 64-bit files that --disable-gpl leaves in although their headers say GPL.
git -C ffmpeg apply "$here/ffmpeg-gpl-files.patch"
t https://github.com/adah1972/libunibreak/releases/download/libunibreak_$v_libunibreak/libunibreak-${v_libunibreak//_/.}.tar.gz libunibreak
t https://github.com/libass/libass/releases/download/$v_libass/libass-$v_libass.tar.gz libass
t https://www.lua.org/ftp/lua-$v_lua.tar.gz lua
t https://curl.se/download/curl-$v_curl.tar.gz curl
cd ..
for a in arm64 armv7l; do ./build.sh --arch $a mpv; done
# The package keeps the original's thin connecting layer (libplayer.so and classes.jar, MIT) and gets the new libraries.
mkdir "$D/aar"; curl -sfL https://repo1.maven.org/maven2/dev/jdtech/mpv/libmpv/1.1.0/libmpv-1.1.0.aar -o "$D/old.aar"; unzip -q "$D/old.aar" -d "$D/aar"; rm -r "$D/aar/jni/x86" "$D/aar/jni/x86_64"
for a in armeabi-v7a arm64-v8a; do for f in prefix/$a/lib/lib*.so; do "$ndk"/toolchains/llvm/prebuilt/*/bin/llvm-strip --strip-unneeded -o "$D/aar/jni/$a/$(basename $f)" $f; done; done
cd "$D/aar"; zip -qrX "$D/libmpv-1.1.0-no-gpl.aar" .; echo "Built $D/libmpv-1.1.0-no-gpl.aar"
