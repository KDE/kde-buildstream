# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: pyproject
description: Generate and update linker symbol version scripts

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/python3.bst

runtime-depends:
- freedesktop-sdk.bst:components/python3-setuptools.bst

sources:
- kind: pypi
  name: abimap
  url: 'pypi:'
  ref:
    sha256sum: 883caf8e42ad1daecae058a294b769df48b3234df81084b6f7cc80b4bcef5c3b
    suffix: 98/cd/57044525e84c7fbe202e9792c582597603ab609df935efceb96005ec57d3/abimap-0.4.0.tar.gz
