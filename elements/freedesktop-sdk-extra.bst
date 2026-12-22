kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk-extra.git
  track: main
  ref: freedesktop-sdk-extra-26.08.6-162-g3c390eed3384838702f0f88d2a2d2cdfe3715103
- kind: patch_queue
  path: patches/freedesktop-sdk-extra

config:
  overrides:
    freedesktop-sdk.bst: freedesktop-sdk.bst

    # distrobox-next
    components/distrobox.bst: cli/distrobox.bst
