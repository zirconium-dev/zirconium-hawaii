kind: make

sources:
- kind: git_repo
  url: github:89luca89/distrobox.git
  track: main
  ref: 2.0.0-rc.5-15-g0eff968385ceb49666b15e184834d335f394c959
- kind: go_mod_vendor
  ref:
  - module: github.com/stretchr/testify
    version: v1.12.1
    sha256sum: 6874ed1c4b0b7e9feb27989b16c179b36590020633436ae260cefc5f5565589f
  - module: github.com/urfave/cli/v3
    version: v3.14.0
    sha256sum: c02184a74258fa8a4a78d5e45aaf38958489fa6a780971f3f5558d9e3c96f3c8
  - module: go.yaml.in/yaml/v3
    version: v3.0.5
    sha256sum: f2d70caa35f66283aec58b889af8c5f07c374c5934be27a738c1215263e19205
  - module: golang.org/x/sys
    version: v0.50.0
    sha256sum: b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6
  - module: golang.org/x/term
    version: v0.48.0
    sha256sum: 3f6dfe1b6031005d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7
  - module: gopkg.in/ini.v1
    version: v1.68.0
    sha256sum: 8b22660a246b3154b204b1fa8e5a548bea558f972359478a66f9a2c0c4e92a4e

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-go.bst
- freedesktop-sdk.bst:components/git.bst
- freedesktop-sdk.bst:components/make.bst

depends:
- freedesktop-sdk.bst:components/podman.bst

variables:
  # setting GO_BUILD_ENV="" to remove CGO_ENABLED=0
  make-args: >-
    PREFIX="%{prefix}"
    GO_BUILD_ENV=""
    LDFLAGS='-ldflags "%{go_ldflags} -X github.com/89luca89/distrobox/pkg/version.Version=$(VERSION)"'
