kind: meson

sources:
- kind: git_repo
  url: github:OpenGamingCollective/gamescope.git
  track: '*.*.*-ogc*'
  ref: 3.17.2-ogc1-0-gf981a8ce6a7bedc9b3a5a92df6259e33ebdcaefd
# meson subprojects
- kind: meson_wrap_git
  name: glm
  url: github:g-truc/glm.git
  ref: 0af55ccecd98d4e5a8d1fad7de25ba429d60e863
- kind: meson_wrap_git
  name: stb
  url: github:nothings/stb.git
  ref: 5736b15f7ea0ffb08dd38af21067c314d6a3aae9
# git submodules
- kind: git_module
  path: subprojects/wlroots
  url: freedesktop:wlroots/wlroots.git
  ref: d783533489e1f75d6886c2ab5c5960090ef268f8
- kind: git_module
  path: subprojects/libliftoff
  url: freedesktop:matte-schwartz/libliftoff.git
  ref: 47b903e6a0c018852ff327ececba2e9ad8c62c37
- kind: git_module
  path: subprojects/vkroots
  url: github:Joshua-Ashton/vkroots
  ref: 20733b938267dcac60f6ac105dbb757f9cc8df9c
- kind: git_module
  path: subprojects/openvr
  url: github:ValveSoftware/openvr.git
  ref: ff87f683f41fe26cc9353dd9d9d7028357fd8e1a
- kind: git_module
  path: src/reshade
  url: github:Joshua-Ashton/reshade
  ref: 696b14cd6006ae9ca174e6164450619ace043283

- kind: local
  path: files/gamescope

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst
- freedesktop-sdk.bst:components/git.bst
- freedesktop-sdk.bst:components/cmake.bst
- freedesktop-sdk.bst:components/patch.bst
- freedesktop-sdk.bst:components/vulkan-headers.bst
- freedesktop-sdk.bst:components/glslang.bst
- freedesktop-sdk.bst:components/wayland-protocols.bst
- gnome-build-meta.bst:core-deps/catch2.bst
- deps/google-benchmark.bst

depends:
- freedesktop-sdk.bst:components/lcms.bst
- freedesktop-sdk.bst:components/libavif.bst
- freedesktop-sdk.bst:components/libcap.bst
- freedesktop-sdk.bst:components/libdecor.bst
- freedesktop-sdk.bst:components/libdrm.bst
- freedesktop-sdk.bst:components/libei.bst
- freedesktop-sdk.bst:components/libinput.bst
- freedesktop-sdk.bst:components/libseat.bst
- freedesktop-sdk.bst:components/libdisplay-info.bst
- freedesktop-sdk.bst:components/pipewire.bst
- freedesktop-sdk.bst:components/xorg-lib-x11.bst
- freedesktop-sdk.bst:components/xorg-lib-xcb.bst
- freedesktop-sdk.bst:components/xorg-lib-xcomposite.bst
- freedesktop-sdk.bst:components/xorg-lib-xcursor.bst
- freedesktop-sdk.bst:components/xorg-lib-xdamage.bst
- freedesktop-sdk.bst:components/xorg-lib-xext.bst
- freedesktop-sdk.bst:components/xorg-lib-xfixes.bst
- freedesktop-sdk.bst:components/xorg-lib-xi.bst
- freedesktop-sdk.bst:components/xorg-lib-xrender.bst
- freedesktop-sdk.bst:components/xorg-lib-xtst.bst
- freedesktop-sdk.bst:components/xorg-lib-xxf86vm.bst
- freedesktop-sdk.bst:components/libxkbcommon.bst
- freedesktop-sdk.bst:components/pixman.bst
- freedesktop-sdk.bst:components/sdl3.bst
- freedesktop-sdk.bst:components/sdl2-compat.bst
- freedesktop-sdk.bst:components/systemd-libs.bst
- freedesktop-sdk.bst:components/vulkan-icd-loader.bst
- freedesktop-sdk.bst:components/wayland.bst
- freedesktop-sdk.bst:components/xcb-util-wm.bst
- freedesktop-sdk.bst:components/xwayland.bst
- freedesktop-sdk.bst:components/xorg-util-macros.bst
- gnome-build-meta.bst:core-deps/xorg-lib-xmu.bst
- freedesktop-sdk.bst:components/spirv-headers.bst
- freedesktop-sdk.bst:components/pciutils.bst
- deps/libxres.bst
- deps/luajit.bst

config:
  configure-commands:
    (<):
    - |
      # Replace spirv-headers include with the system directory
      sed -i 's^../thirdparty/SPIRV-Headers/include/spirv/^%{includedir}/spirv/^' src/meson.build

variables:
  meson-local: >-
    -Dpipewire=enabled
    -Dforce_fallback_for=glm,stb,libliftoff,vkroots,wlroots
