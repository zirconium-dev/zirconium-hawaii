kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk-extra.git
  track: main
  ref: freedesktop-sdk-extra-26.08.6-91-gdd1d6a7c4b0b02e4d4f5264a2382976f17692953
- kind: patch_queue
  path: patches/freedesktop-sdk-extra

config:
  overrides:
    freedesktop-sdk.bst: freedesktop-sdk.bst

    # distrobox-next
    components/distrobox.bst: cli/distrobox.bst
