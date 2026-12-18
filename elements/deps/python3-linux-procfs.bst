kind: manual

sources:
- kind: git_repo
  url: kernel:libs/python/python-linux-procfs/python-linux-procfs.git
  track: v*
  ref: v0.7.5-0-g26e24d3d9188929bf3d4ac92f75f822f161f6574

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:components/python3.bst

config:
  build-commands:
  - |
    python -m build -nw

    # check
    python bitmasklist_test.py
  install-commands:
  - |
    python -m installer -d "%{install-root}" dist/*.whl
  - |
    %{install-extra}

