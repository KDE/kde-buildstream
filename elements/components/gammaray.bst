# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: cmake

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
- freedesktop-sdk.bst:components/dbus.bst
- freedesktop-sdk.bst:components/fontconfig.bst
- freedesktop-sdk.bst:components/glib.bst
- freedesktop-sdk.bst:components/libxkbcommon.bst
- freedesktop-sdk.bst:components/mesa-headers.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- qt.bst

variables:
  cmake-local: >-
    -DBUILD_TESTING=OFF
    -DGAMMARAY_BUILD_DOCS=OFF

sources:
- kind: git_repo
  url: github:KDAB/GammaRay
  track: 'v*'
  exclude:
  - '*beta*'
  ref: v3.5.0-0-g5f5189753b55bdcb922d61d0a2004f8598e3147e
