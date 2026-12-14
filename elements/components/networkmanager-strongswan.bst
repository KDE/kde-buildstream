# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

# Inspired by ArchLinux's PKGBUILD: https://gitlab.archlinux.org/archlinux/packaging/packages/networkmanager-strongswan/-/raw/main/PKGBUILD?ref_type=heads
kind: autotools

description: Strongswan NetworkManager plugin

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/openssl.bst

sources:
- kind: anitya
  project-id: 4899
  url: 'strongswan:strongswan-{version}.tar.bz2'
  ref:
    version: 6.2.0
    sha256sum: d67e527b9d5c4293e5f018e58736e2617f51a2c1761665ca1b6ff34cf3a0421c
