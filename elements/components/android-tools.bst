# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

# Inspired by ArchLinux's PKGBUILD: https://gitlab.archlinux.org/archlinux/packaging/packages/android-tools/-/raw/main/PKGBUILD?ref_type=heads
kind: cmake-cache

description: Android platform tools

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
- freedesktop-sdk.bst:components/abseil-cpp.bst
- freedesktop-sdk.bst:components/brotli.bst
- freedesktop-sdk.bst:components/ccache.bst
- freedesktop-sdk.bst:components/libusb.bst
- freedesktop-sdk.bst:components/lz4.bst
- freedesktop-sdk.bst:components/protobuf.bst
- freedesktop-sdk.bst:components/zstd.bst
- components/libgtest.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst

variables:
  cmake-local: >-
    -DANDROID_TOOLS_USE_BUNDLED_FMT=ON
    -DANDROID_TOOLS_USE_BUNDLED_LIBUSB=ON
    -DANDROID_TOOLS_LIBUSB_ENABLE_UDEV=ON
    -Dprotobuf_MODULE_COMPATIBLE=ON

sources:
- kind: anitya
  project-id: 226905
  url: 'github:nmeum/android-tools/releases/download/{version}/android-tools-{version}.tar.xz'
  # 37.0.0 ships this unused formatter symlink with one ".." too many,
  # causing it to escape the staging directory and fail safe extraction.
  exclude:
  - vendor/adb/rustfmt.toml
  ref:
    version: 37.0.1
    sha256sum: bf9647dd9cdfebf9540765c075c002b4a562bae911d226ef47be4db38a37cc03
- kind: patch
  path: elements/components/patch/android-tools-37.0.0-protobuf-36.patch
