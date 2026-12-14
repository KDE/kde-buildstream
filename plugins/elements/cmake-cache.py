# SPDX-License-Identifier: BSD-2-Clause
# SPDX-FileCopyrightText: 2026 KDE BuildStream contributors

import os
from pathlib import Path

from buildstream_plugins.elements import cmake


class CMakeCacheElement(cmake.CMakeElement):
    def __init__(self, context, project, load_element, _plugin_conf, *, artifact_key=None):
        defaults = Path(cmake.__file__).with_suffix(".yaml")
        super().__init__(context, project, load_element, str(defaults), artifact_key=artifact_key)

    def configure_sandbox(self, sandbox):
        super().configure_sandbox(sandbox)
        environment = dict(sandbox._get_configured_environment())
        host_socket = os.environ.get("BST_CCACHE_SOCKET")
        remote = self._get_context().remote_execution_specs
        if not host_socket or (remote and remote.exec_spec) or not Path(host_socket).is_socket():
            environment["CCACHE_DISABLE"] = "true"
        else:
            socket_path = "/run/bst-ccache.sock"
            sandbox.mark_directory(socket_path)
            sandbox._set_mount_source(socket_path, os.path.realpath(host_socket))
            environment["CCACHE_REMOTE_STORAGE"] = f"crsh:{socket_path}"
        sandbox.set_environment(environment)


def setup():
    return CMakeCacheElement
