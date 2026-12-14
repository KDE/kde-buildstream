# SPDX-FileCopyrightText: 2026 Aleix Pol <aleixpol@kde.org>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: manual

build-depends:
- freedesktop-sdk.bst:sdk.bst

config:
  install-commands:
  - ./bootstrap.sh --prefix=%{install-root}/usr --with-libraries=filesystem,system,program_options,iostreams,container,thread
  - ./b2 headers
  - ./b2 install

sources:
- kind: anitya
  project-id: 6845
  url: 'boost_archive:release/{version}/source/boost_{major}_{minor}_{patch}.tar.bz2'
  ref:
    version: 1.93.0
    sha256sum: f398a9271c363c7a6bb51f57734db9226dd8a89be2bad6792ba906c9e5b0febb
