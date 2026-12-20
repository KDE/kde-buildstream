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
  ref: 5.5.6-0-gfd17c671c51d6f752f5497345b8cd789297042a6
