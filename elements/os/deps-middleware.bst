# SPDX-FileCopyrightText: 2025 Aleix Pol Gonzalez <aleix.pol@codethink.co.uk>
# SPDX-License-Identifier: BSD-2-Clause

kind: stack

depends:
- freedesktop-sdk.bst:components/pipewire-daemon.bst # pipewire
- freedesktop-sdk.bst:components/wireplumber.bst
- freedesktop-sdk.bst:components/xwayland.bst # xorg-xwayland
- freedesktop-sdk.bst:components/geoclue.bst # geoclue: backend for QtPositioning, used for Night Light automatic location mode
- freedesktop-sdk.bst:components/libva.bst # libva: Hardware accelerated video in general
- freedesktop-sdk.bst:components/fwupd.bst # fwupd: for Discover backend
- freedesktop-sdk.bst:components/rsync.bst # rsync: kup, for one of the backends
- freedesktop-sdk-extra.bst:components/dnsmasq.bst # dnsmasq: Hotspot creation and networking in VMs
- freedesktop-sdk-extra.bst:components/nss-mdns.bst # nss-mdns: Needed for Avahi mDNS for local domain resolving etc.
- components/networkmanager-strongswan.bst # networkmanager-strongswan: VPN support for NetworkManager
- components/networkmanager-vpn-plugin-l2tp.bst # networkmanager-vpn-plugin-l2tp: VPN support for NetworkManager
- freedesktop-sdk-extra.bst:components/networkmanager-vpn-plugin-openvpn.bst # networkmanager-vpn-plugin-openvpn: VPN support for NetworkManager
# - components/networkmanager-vpn-plugin-pptp.bst # networkmanager-vpn-plugin-pptp: VPN support for NetworkManager
- components/networkmanager-vpn-plugin-vpnc.bst # networkmanager-vpn-plugin-vpnc: VPN support for NetworkManager
- components/nfs-utils.bst # nfs-utils: Support harness for NFS mounting
- components/ufw.bst # ufw: Simple firewall; consider switching to firewalld once the KCM supports zones
# - components/pipewire-ffado.bst # pipewire-ffado: FireWire/IEEE 1394 audio
# - components/pipewire-roc.bst # pipewire-roc: ROC streaming
- components/appmenu-gtk-module.bst # appmenu-gtk-module: plasma-desktop, for global menu support in GTK 3 apps
- components/bup.bst # bup: kup, for one of the backends
- components/catdoc.bst # catdoc: kfilemetadata, for indexing old MS word docs
- components/gocryptfs.bst # gocryptfs: Needed to mount Plasma Vaults
- components/jxrlib.bst # jxrlib: kimageformats
- components/libRaw.bst # libraw: kimageformats
- components/lrzip.bst # lrzip: ark, for lzma, rzip, and zpaq compressed archives
- components/lzop.bst # lzop: ark, for lzo compressed archives
- components/noto-fonts.bst # noto-fonts: Our base font, Noto
- freedesktop-sdk.bst:components/noto-cjk.bst # noto-fonts-cjk: Noto CJK scripts
- freedesktop-sdk.bst:components/noto-emoji.bst # noto-fonts-emoji: Noto emojis
- components/openexr.bst # openexr: kimageformats
- components/opus-tools.bst # opus-tools: audiocd-kio, opus encoding
- components/quota-tools.bst # quota-tools: kdeplasma-addons, for Disk Quota widget
- freedesktop-sdk-extra.bst:components/samba.bst # samba: For sharing local folders via Samba
- components/switcheroo-control.bst # switcheroo-control: kio, for launching apps on non-default GPU
- components/unrar.bst # unrar: ark, for RAR decompression support
- freedesktop-sdk-extra.bst:components/xdg-desktop-portal-gtk.bst # xdg-desktop-portal-gtk: GTK/Flatpak icon settings syncing
- components/dmidecode.bst # inxi uses it to inspect the hardware configuration
- freedesktop-sdk-extra.bst:components/libmtp.bst # MTP device access for kio-extras
- freedesktop-sdk-extra.bst:components/editorconfig-core-c.bst # EditorConfig support for KTextEditor
- freedesktop-sdk-extra.bst:components/libzip.bst # ZIP archive support
- components/libvips.bst # appstream composer depends on it
