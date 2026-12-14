# SPDX-FileCopyrightText: 2026 Hadi Chokr <hadichokr@icloud.com>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: cmake-cache

description: GPUs process monitoring for AMD, Intel and NVIDIA

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-cmake.bst
- freedesktop-sdk.bst:components/ccache.bst
- freedesktop-sdk.bst:components/systemd.bst
- freedesktop-sdk.bst:extensions/mesa/libdrm.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:bootstrap/ncurses.bst
- freedesktop-sdk.bst:components/libdrm.bst
- freedesktop-sdk.bst:components/systemd-libs.bst

environment:
  PKG_CONFIG_PATH: '/usr/lib/%{gcc_triplet}/GL/default/lib/pkgconfig:'

variables:
  cmake-local: >-
    -DNVIDIA_SUPPORT=ON
    -DAMDGPU_SUPPORT=ON
    -DBUILD_TESTING=OFF

sources:
- kind: git_repo
  url: github:Syllo/nvtop.git
  track: '*'
  ref: 3.4.0-0-gfbe10276768919657ea608e48b92569727d67c99
