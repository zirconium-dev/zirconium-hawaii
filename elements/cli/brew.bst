kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: 93debfe361bb4e6f36d225ccf6ecdce78a7708463f0d33dbc20c0d54f1bac10e

config:
  source: /system_files
  target: /
