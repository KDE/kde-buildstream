# SPDX-FileCopyrightText: 2026 Aleix Pol Gonzalez <aleixpol@kde.org>
# SPDX-License-Identifier: BSD-2-Clause

kind: pyproject

build-depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python-setuptools.bst

depends:
- freedesktop-sdk.bst:components/python3.bst
- freedesktop-sdk.bst:public-stacks/runtime-minimal.bst
- freedesktop-sdk.bst:components/python3-hatchling.bst
- components/python3-hatch-fancy-pypi-readme.bst

sources:
- kind: pypi
  name: httpx
  url: 'pypi:'
  ref:
    sha256sum: 700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593
    suffix: 9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz
