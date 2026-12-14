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
- freedesktop-sdk.bst:components/mesa-headers.bst
- qt/qtbase.bst
- qt/qtdeclarative.bst
- qt/qtquicktimeline.bst
- qt/qtshadertools.bst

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
  url: qt:qt/{major}.{minor}/{version}/submodules/qtquick3d-everywhere-src-{version}.tar.xz
  ref:
    version: 6.12.1
    sha256sum: 32ba7a637f05ae2e198b215a814a3945b6b9ddd3b5fafff2406436994ccc0843
