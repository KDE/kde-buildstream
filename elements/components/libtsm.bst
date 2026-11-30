# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: meson

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/libxkbcommon.bst

variables:
  meson-local: >-
    -Dtests=false
    -Dgtktsm=false

sources:
- kind: git_repo
  url: github:kmscon/libtsm.git
  track: v*
  ref: 88f335f02f8706054e3ac073f9e8629b079338ab
  ref-format: sha1
