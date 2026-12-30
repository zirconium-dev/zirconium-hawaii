kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: f5b0c3d5be70de99294f41517ab95d1d63724ef46e04da8f904272985bffbe0d

config:
  source: /system_files
  target: /
