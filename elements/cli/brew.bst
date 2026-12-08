kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: a0af46ae477b366f1a39274b14e7fd724bf7f2ebc1f2c64eb4413f26d3509a73

config:
  source: /system_files
  target: /
