# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

# Inspired by ArchLinux's PKGBUILD: https://gitlab.archlinux.org/archlinux/packaging/packages/networkmanager-vpnc/-/raw/main/PKGBUILD?ref_type=heads
description: NetworkManager VPN plugin for VPNC

kind: autotools

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst
- freedesktop-sdk-extra.bst:components/intltool.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/gtk3.bst
- freedesktop-sdk.bst:components/networkmanager.bst
- freedesktop-sdk-extra.bst:components/libnma.bst

sources:
- kind: git_repo
  url: gnome:NetworkManager-vpnc.git
  track: '*'
  exclude:
  - '*rc*'
  - '*beta*'
  - '*dev*'
  ref: 1.4.0-0-ge915b09ed53edda9536858cab9a67ec491c2e2f2
