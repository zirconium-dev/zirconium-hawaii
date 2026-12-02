kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk-extra.git
  track: freedesktop-sdk-extra-26.08*
  ref: freedesktop-sdk-extra-26.08.6-0-g23076a8ce59c26c385561a21bd5e4ec06f55253a

config:
  overrides:
    freedesktop-sdk.bst: freedesktop-sdk.bst
