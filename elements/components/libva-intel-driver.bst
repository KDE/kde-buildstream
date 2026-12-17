# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

# Inspired by ArchLinux's PKGBUILD: https://gitlab.archlinux.org/archlinux/packaging/packages/libva-intel-driver/-/raw/main/PKGBUILD?ref_type=heads
kind: meson

description: VA-API implementation for Intel G45 and HD Graphics family

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/libva.bst
- freedesktop-sdk.bst:extensions/mesa/libdrm.bst
- freedesktop-sdk.bst:components/intel-gen4asm.bst

environment:
  PKG_CONFIG_PATH: '/usr/lib/%{gcc_triplet}/GL/default/lib/pkgconfig:'

sources:
- kind: git_repo
  url: github:irql-notlessorequal/intel-vaapi-driver.git
  track: '*'
  exclude:
  - '*rc*'
  - '*beta*'
  - '*alpha*'
  - '*pre*'
  ref: 2.4.6-0-gbf0fd25fe880c619a0595799535cf6d5f8391306
