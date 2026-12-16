# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: pyproject

description: Linux /proc abstraction classes for Python

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/python3.bst

sources:
- kind: git_repo
  url: kernel:pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git
  track: 'v*'
  ref: v0.7.5-0-g26e24d3d9188929bf3d4ac92f75f822f161f6574
