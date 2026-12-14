# SPDX-FileCopyrightText: 2026 Aleix Pol <aleixpol@kde.org>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: cmake-cache

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
- freedesktop-sdk.bst:components/ccache.bst
- freedesktop-sdk.bst:sdk.bst

depends:
- freedesktop-sdk.bst:components/libxkbcommon.bst
- freedesktop-sdk.bst:components/protobuf.bst
- qt/qtbase.bst
- qt/qtdeclarative.bst

environment:
  INSTALL_ROOT: '%{install-root}'
  FLATPAK_DEST: '%{prefix}'

public:
  bst:
    split-rules:
      devel:
        (>):
        - '%{prefix}/bin'
        - '%{prefix}/bin/**'

sources:
- kind: anitya
  project-id: 7927
  url: qt:qt/{major}.{minor}/{version}/submodules/qtgrpc-everywhere-src-{version}.tar.xz
  ref:
    version: 6.12.1
    sha256sum: b68068b0b60924dde6199950ff0f813feb93f7df62a1f2c854e63dbb6b509f67
