# The mpv player in Lampfin for Fire TV

For files that Google's ExoPlayer can't handle well, Lampfin for Fire TV uses [libmpv-android 1.1.0](https://github.com/jarnedemeulemeester/libmpv-android/tree/v1.1.0), which contains mpv 0.42.0 and FFmpeg 9.0.2, built here without their GPL parts. Lampfin itself isn't open source and isn't here.

- `libmpv-1.1.0-no-gpl.aar` is the player that Lampfin uses. It is a zip file with the libraries under `jni`.
- `no-gpl.patch` changes two settings in libmpv-android's build. `ffmpeg-gpl-files.patch` leaves out three FFmpeg files that the setting leaves in although their headers say GPL. mpv and the other libraries aren't changed.
- `build.sh` downloads the source and builds the player again on a Mac.

## Using your own version

In Lampfin's APK, which is a zip file, the player is in `lib/armeabi-v7a` and `lib/arm64-v8a` as separate files, such as `libmpv.so` and `libavcodec.so`. You can build changed ones with `build.sh`, put them in place of those files and sign the APK with your own key. Taking the app apart to do this or to fix problems in your changes is allowed. If you need a copy of the app to do it with, open an issue on this page and ask.

## Licenses

mpv and FFmpeg as built here are under the [GNU Lesser General Public License, version 3](../LGPL-3.0.txt) or later, which adds to the [GNU General Public License, version 3](../GPL-3.0.txt). libmpv-android is under the [MIT License](LICENSE-libmpv-android). The player also contains libass, FreeType, HarfBuzz, FriBidi, libunibreak, Fontconfig, dav1d, libplacebo, Mbed TLS, libxml2, curl and Lua, each under its own license. It comes with no warranty.
