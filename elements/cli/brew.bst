kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: 9f9c790be806940be501d8d1e5d078bb2ad15f32ced5b38bbc85bbc364b8663f

config:
  source: /system_files
  target: /
