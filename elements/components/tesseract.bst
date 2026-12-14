# SPDX-FileCopyrightText: 2026 Aleix Pol <aleixpol@kde.org>
#
# SPDX-License-Identifier: BSD-2-Clause

kind: autotools

description: This package contains an OCR engine - libtesseract and a command line program - tesseract

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-autotools.bst
- freedesktop-sdk.bst:components/asciidoc.bst
- freedesktop-sdk.bst:components/icu.bst
- freedesktop-sdk.bst:components/pango.bst

depends:
- freedesktop-sdk.bst:components/curl.bst
- freedesktop-sdk.bst:components/gcc-libs.bst
- freedesktop-sdk.bst:components/libarchive.bst
- components/leptonica.bst

config:
  build-commands:
    (>):
    - |
      make training

  install-commands:
    (>):
    - |
      make DESTDIR="%{install-root}" training-install

sources:
- kind: git_repo
  url: github:tesseract-ocr/tesseract.git
  track: '*'
  exclude:
  - '*rc*'
  - '*beta*'
  - '*alpha*'
  - '*dev*'
  ref: 5.5.5-0-g4292f6890aa86ef64eba32090358f40f69dd6d28
