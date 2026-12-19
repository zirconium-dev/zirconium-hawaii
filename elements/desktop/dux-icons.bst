kind: make

sources:
- kind: git_repo
  url: github:duxlabs-dev/dux-icons.git
  track: master
  ref: v2.2.0-1-gca8465f1ab1d3c5fd8d38bfce856324100ac489c

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
- freedesktop-sdk.bst:components/go.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
