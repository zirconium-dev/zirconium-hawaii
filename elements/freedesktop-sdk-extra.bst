kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk-extra.git
  track: main
  ref: freedesktop-sdk-extra-26.08.6-3-gbb2eb552a2dc026ce5b2f8dba1205c66e56217ca

config:
  overrides:
    freedesktop-sdk.bst: freedesktop-sdk.bst

    # distrobox-next
    components/distrobox.bst: cli/distrobox.bst
