# The video players in Lampfin

The Fire TV player is in [fire-tv](fire-tv). The rest of this page is about Apple TV, iPhone and iPad, where Lampfin plays video with [MPVUI 0.11.0](https://github.com/LePips/MPVUI/tree/0.11.0), which contains mpv 0.41.0 and FFmpeg 9.0.2. This page has the source of the changes, the finished player and the way to build it. Lampfin itself isn't open source and isn't here. The `docs` folder has its [help](https://dkuruvilla12.github.io/lampfin-player/support.html) and [privacy](https://dkuruvilla12.github.io/lampfin-player/privacy.html) pages.

- `MPVUI/Libmpv.xcframework.zip` is the player that Lampfin uses. `MPVUI/Sources` is MPVUI's own code, with parts for other systems left out.
- `no-gpl.patch` is what was changed in MPVUI's build: it leaves out Samba and the GPL parts of mpv and FFmpeg, including three FFmpeg files that its own switch leaves in although their headers say GPL.
- `build.sh` downloads the source and builds the player again. MPVUI's [build folder](https://github.com/LePips/MPVUI/tree/0.11.0/Build) has its changes to mpv and FFmpeg, and `Inputs.lock.json` there lists where each part comes from.

## Using your own version

In Lampfin the player is a separate file, `Lampfin.app/Frameworks/Libmpv.framework`. You can build a changed one with `build.sh`, put it in place of that file and sign the app again with your own Apple developer account. Taking the app apart to do this or to fix problems in your changes is allowed. If you need a copy of the app to do it with, open an issue on this page and ask.

## Licenses

mpv and FFmpeg as built here are under the [GNU Lesser General Public License, version 3](LGPL-3.0.txt) or later, which adds to the [GNU General Public License, version 3](GPL-3.0.txt). MPVUI is under the [MIT License](MPVUI/LICENSE), copyright Ethan Pippin. The player also contains GnuTLS, Nettle, GMP, libass, FreeType, HarfBuzz, FriBidi, libunibreak, libbluray, uavs3d, libdovi, MoltenVK, SPIRV-Cross, shaderc, Little CMS, libplacebo, dav1d and uchardet, each under its own license. It comes with no warranty.
