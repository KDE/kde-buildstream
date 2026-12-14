#!/bin/sh
# SPDX-License-Identifier: BSD-2-Clause
# SPDX-FileCopyrightText: 2026 Harald Sitter <sitter@kde.org>

set -eux

if [ "${KDECI_BUILD:-}" = "TRUE" ]; then
    sudo pacman --sync --refresh --noconfirm lzip # lzip needed by the gettext element

    python3 -m venv .venv --system-site-packages
    . .venv/bin/activate
    python3 -m pip install --upgrade pip
    python3 -m pip install 'BuildStream>=2.7' buildstream-plugins dulwich tomlkit

    [ -d ~/.config ] || mkdir ~/.config
    cp buildstream.conf.writable ~/.config/buildstream.conf
    set +x
    echo "$BST_CACHE_TOKEN" > /tmp/bst-cache-token
    set -x
fi

PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover tools

cleanup_ccache_helper() {
    if [ -n "$ccache_helper_pid" ]; then
        kill "$ccache_helper_pid" 2>/dev/null || true
        wait "$ccache_helper_pid" 2>/dev/null || true
    fi
    rm -rf -- "$ccache_helper_dir"
}

if [ "${CCACHE_TOKEN:+set}" = set ]; then
    ccache_helper_dir=$(mktemp -d /tmp/kde-bst-ccache.XXXXXXXX)
    ccache_helper_pid=
    export BST_CCACHE_SOCKET="$ccache_helper_dir/ccache.sock"
    trap cleanup_ccache_helper EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM

    (
        unset CCACHE_TOKEN
        GOBIN="$ccache_helper_dir" go install github.com/ccache/ccache-storage-http-go@v0.10.1
    )

    set +x
    CRSH_IPC_ENDPOINT="$BST_CCACHE_SOCKET" CRSH_IDLE_TIMEOUT=0 \
        CRSH_URL=https://ccache.cache.kde-linux.haraldsitter.eu \
        CRSH_NUM_ATTR=2 CRSH_ATTR_KEY_0=layout CRSH_ATTR_VALUE_0=bazel \
        CRSH_ATTR_KEY_1=bearer-token CRSH_ATTR_VALUE_1="$CCACHE_TOKEN" \
        "$ccache_helper_dir/ccache-storage-http-go" &
    ccache_helper_pid=$!
    unset CCACHE_TOKEN
    set -x
fi

# Globs are for bst, not the shell.
set -f
TARGETS="components/**.bst os/**.bst qt/**.bst tests/**.bst"
bst build $TARGETS
python3 tools/check-missing-deps.py $TARGETS
