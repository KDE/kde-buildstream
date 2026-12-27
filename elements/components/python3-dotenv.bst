# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: pyproject

description: Read key-value pairs from .env files into Python environment variables

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/python3.bst

sources:
- kind: pypi
  name: python-dotenv
  url: 'pypi:'
  ref:
    sha256sum: 1167a9181eac99aaee333b23145ef2c9c4f616bb079738aa7f4ccd2bbcaac245
    suffix: 82/6c/4ad2b1fd498588b670e69dede1e18e9e12674789105b7bf0e373abbd06f2/python_dotenv-1.2.5.tar.gz
