# SPDX-FileCopyrightText: 2026 Hadi Chokr <hadichokr@icloud.com>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: autotools

description: NTFS filesystem driver and utilities

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/gnutls.bst
- freedesktop-sdk.bst:components/libgcrypt.bst
- freedesktop-sdk.bst:components/util-linux.bst

variables:
  conf-local: >-
    --disable-ldconfig
    --disable-static
    --enable-xattr-mappings
    --enable-posix-acls
    --enable-extras
    --enable-crypto
    --mandir=%{mandir}
    --sbindir=/usr/bin

config:
  configure-commands:
    (<):
    - |
      autoreconf -fiv
      sed 's|$(DESTDIR)/sbin|$(DESTDIR)/usr/bin|g' -i {ntfsprogs,src}/Makefile.in
      sed 's|$(DESTDIR)$(sbindir)|$(DESTDIR)/usr/bin|g' -i {ntfsprogs,src}/Makefile.in

  install-commands:
  - |
    make DESTDIR="%{install-root}" \
      rootbindir=/usr/bin \
      rootsbindir=/usr/bin \
      rootlibdir=/usr/lib \
      sbindir=/usr/bin \
      install
  - ln -s /usr/bin/ntfs-3g "%{install-root}/usr/bin/mount.ntfs"

sources:
- kind: git_repo
  url: github:tuxera/ntfs-3g.git
  track: '*'
  exclude:
  - '*rc*'
  - '*beta*'
  ref: 2026.11.30-0-g76c5f3de5103c50889c7ad1709bb423139489eba
