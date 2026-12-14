# SPDX-FileCopyrightText: 2026 Aleix Pol <aleixpol@kde.org>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: cmake-cache

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
- freedesktop-sdk.bst:components/ccache.bst
- freedesktop-sdk.bst:components/python3.bst
- components/abimap.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/krb5.bst

sources:
- kind: anitya
  project-id: 1729
  url: 'libssh:files/{major}.{minor}/libssh-{version}.tar.xz'
  ref:
    version: 0.12.2
    sha256sum: 49560f677d96e3706a904ac2de1116e25f3680937d51e5c92198fcba4a1c1e9f
