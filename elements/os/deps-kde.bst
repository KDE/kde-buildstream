# SPDX-FileCopyrightText: 2025 Aleix Pol Gonzalez <aleix.pol@codethink.co.uk>
# SPDX-License-Identifier: BSD-2-Clause

kind: stack

depends:
- freedesktop-sdk.bst:public-stacks/buildsystem-python.bst
- freedesktop-sdk.bst:sdk.bst
- freedesktop-sdk.bst:components/python3-lxml.bst
- freedesktop-sdk.bst:components/python3-sphinx.bst
- freedesktop-sdk.bst:components/docbook-xml.bst
- freedesktop-sdk.bst:components/docbook-xsl.bst
- freedesktop-sdk.bst:components/networkmanager.bst
- freedesktop-sdk.bst:components/modemmanager.bst
- freedesktop-sdk.bst:components/linux-pam-base.bst
- freedesktop-sdk.bst:components/polkit.bst
- freedesktop-sdk.bst:components/polkit-gobject.bst
- freedesktop-sdk.bst:components/grpc.bst
- freedesktop-sdk.bst:components/xwayland.bst
- freedesktop-sdk.bst:components/gpgmepp.bst
- freedesktop-sdk.bst:components/libndp.bst
- freedesktop-sdk.bst:components/rust.bst
- freedesktop-sdk.bst:components/libnl.bst
- freedesktop-sdk.bst:components/libei.bst
- freedesktop-sdk.bst:components/libdisplay-info.bst
- freedesktop-sdk.bst:components/libevdev.bst
- freedesktop-sdk.bst:components/libinput.bst
- freedesktop-sdk.bst:components/mtdev.bst
- freedesktop-sdk.bst:components/python3-jinja2.bst
- freedesktop-sdk.bst:components/python3-psutil.bst # drkonqi
- freedesktop-sdk.bst:components/python3-ruamel-yaml.bst # union
- freedesktop-sdk.bst:components/python3.bst
- freedesktop-sdk.bst:components/git.bst
- freedesktop-sdk.bst:components/elfutils.bst # heaptrack
- freedesktop-sdk.bst:components/libunwind.bst # heaptrack
- freedesktop-sdk.bst:components/hwdata.bst # pretty hardware info in kwin
- freedesktop-sdk-extra.bst:components/python3-websockets.bst # kapsule
- os/deps-core.bst
- os/deps-middleware.bst
- os/deps-apps.bst
- os/deps-cli.bst
- components/lm-sensors.bst
- components/tesseract.bst # Spectacle OCR
- freedesktop-sdk-extra.bst:components/libgit2.bst # kup
- components/libssh.bst # konsole
- components/sshfs.bst # kdeconnect: browse phone storage
- components/freerdp.bst # krdp
- components/boost.bst
- freedesktop-sdk-extra.bst:components/exiv2.bst
- components/corrosion.bst
- components/lmdb.bst # baloo
- components/libaccounts-glib.bst
- components/libstemmer.bst
- components/canberra.bst
- components/perl-uri-escape.bst
- components/qrencode.bst # prison
- components/libdmtx.bst # prison
- components/zxing.bst # prison
- components/pygdbmi.bst # drkonqi
- components/python3-sentry-sdk.bst # drkonqi
- components/python3-httpx.bst # kapsule
- components/python3-dbus-fast.bst # kapsule
- components/py-setproctitle.bst
- components/qcoro.bst # konsole
- components/libqalculate.bst # krunner
- freedesktop-sdk-extra.bst:components/anthy.bst # plasma-keyboard
- components/libchewing.bst # plasma-keyboard
- freedesktop-sdk-extra.bst:components/libhangul.bst # plasma-keyboard
- freedesktop-sdk-extra.bst:components/libpinyin.bst # plasma-keyboard
- qt.bst
- components/xsettingsd.bst # needed by kwin for X11 apps to get the right theme, font, scale etc.
- components/ddcutil.bst # requested by powerdevil

# KDE Linux needs GCC and such installed so that it can build calamares
- components/yamlcpp.bst
- freedesktop-sdk-extra.bst:components/opensc.bst # smartcard support
