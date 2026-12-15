kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: 0d3ecfc53f6d860e7d82edfeb6233295022f934376379812408c5a979ae65b38

config:
  source: /system_files
  target: /
