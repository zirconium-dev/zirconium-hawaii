kind: meson

public:
  bst:
    overlap-whitelist:
    - /usr/include/dwarf.h

sources:
- kind: git_repo
  url: github:davea42/libdwarf-code
  track: v*
  ref: v2.3.4-0-g9fe92456533379acb87f11ce6fe00ff9f7bfbe18

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst

depends:
- freedesktop-sdk.bst:components/elfutils.bst
- freedesktop-sdk.bst:components/zstd.bst
- freedesktop-sdk.bst:components/zlib.bst
