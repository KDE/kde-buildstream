# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: pyproject

description: Python module used for monitoring filesystems events on Linux platforms with inotify.

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/python3.bst

runtime-depends:
- components/python-pyasyncore.bst

sources:
- kind: git_repo
  url: github:seb-m/pyinotify.git
  track: '*'
  ref: 0.9.6-0-g2d716e5ceef8ade1a60eff0bac30de939afb2b8d
