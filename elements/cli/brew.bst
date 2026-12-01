kind: import

sources:
- kind: docker
  url: ghcr:ublue-os/brew
  track: latest
  ref: 2dfbc7797850609fe2abde9e5ade8f412ac8bf9001847cc29601af32c2c43dc4

config:
  source: /system_files
  target: /
