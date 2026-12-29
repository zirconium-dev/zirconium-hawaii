kind: meson

sources:
- kind: git_repo
  url: codeberg:dnkl/fcft.git
  track: "*"
  ref: 3.4.1-0-g11f3e6dfd9937f3651f0b84c06e9b0b8b26fc89f

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst
- freedesktop-sdk.bst:components/pkg-config.bst
- freedesktop-sdk.bst:components/scdoc.bst
- deps/tllist.bst

depends:
- freedesktop-sdk.bst:components/fontconfig.bst
- freedesktop-sdk.bst:components/pixman.bst
- freedesktop-sdk.bst:components/freetype.bst
- freedesktop-sdk.bst:components/harfbuzz.bst
- deps/resvg.bst
- deps/utf8proc.bst

variables:
  meson-local: >-
    -Dgrapheme-shaping=enabled
    -Drun-shaping=enabled
