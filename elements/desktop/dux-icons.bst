kind: make

sources:
- kind: git_repo
  url: github:duxlabs-dev/dux-icons.git
  track: master
  ref: v0.4.1-4-ga44faa3dfaa18c7e04e45f2d1a3e3329e36f1a5e

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-make.bst
- freedesktop-sdk.bst:components/go.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
