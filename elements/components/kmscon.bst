# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: meson

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-meson.bst
- freedesktop-sdk.bst:components/docbook-xsl.bst
- freedesktop-sdk.bst:components/dracut.bst
- freedesktop-sdk.bst:components/fontconfig.bst
- freedesktop-sdk.bst:components/freetype.bst
- freedesktop-sdk.bst:components/libglvnd.bst
- freedesktop-sdk.bst:components/libxslt.bst
- freedesktop-sdk.bst:components/mesa-headers.bst
- freedesktop-sdk.bst:components/pango.bst
- freedesktop-sdk.bst:components/rust.bst
- freedesktop-sdk.bst:components/systemd.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/fontconfig.bst
- freedesktop-sdk.bst:components/freetype.bst
- freedesktop-sdk.bst:components/glib.bst
- freedesktop-sdk.bst:components/libdbus.bst
- freedesktop-sdk.bst:components/libdrm.bst
- freedesktop-sdk.bst:components/libglvnd.bst
- freedesktop-sdk.bst:components/libxkbcommon.bst
- freedesktop-sdk.bst:components/pango.bst
- freedesktop-sdk.bst:components/systemd-libs.bst
- freedesktop-sdk.bst:components/zlib.bst
- components/libtsm.bst

variables:
  meson-local: >-
    -Dtests=false
    -Drenderer_gltex=disabled
    -Dvideo_drm3d=disabled

sources:
- kind: git_repo
  url: github:kmscon/kmscon.git
  track: v*
  ref: 63193101afb46979f2eeb48e9c4949ed80e53b79
  ref-format: sha1
- kind: remote
  url: crates:crates/arrayvec/0.7.9/download
  directory: subprojects/packagecache
  filename: arrayvec-0.7.9.tar.gz
  ref: 47a64a0fd06e123e9e3cf3ad01432af17dcab8185e8023edcf184fe696f9675d
- kind: remote
  url: crates:crates/memchr/2.8.4/download
  directory: subprojects/packagecache
  filename: memchr-2.8.4.tar.gz
  ref: 4566d79b1fa17cb1520b5ec00f8d8865b2121b8e2e27a6ebbac504f45d86eb36
- kind: remote
  url: crates:crates/smallvec/1.16.6/download
  directory: subprojects/packagecache
  filename: smallvec-1.16.6.tar.gz
  ref: 3244542535d5de959d90ec55d1b5ff0fd2bb7b1310223907d5f11932847f7b59
- kind: remote
  url: crates:crates/toml-span/0.7.2/download
  directory: subprojects/packagecache
  filename: toml-span-0.7.2.tar.gz
  ref: ac7807845e399906fbe4e7f57369d284d5bf102836423073290b7c01948dbda3
- kind: remote
  url: crates:crates/unicode-width/0.2.3/download
  directory: subprojects/packagecache
  filename: unicode-width-0.2.3.tar.gz
  ref: ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557
- kind: remote
  url: crates:crates/vte/0.15.0/download
  directory: subprojects/packagecache
  filename: vte-0.15.0.tar.gz
  ref: a5924018406ce0063cd67f8e008104968b74b563ee1b85dde3ed1f7cb87d3dbd
