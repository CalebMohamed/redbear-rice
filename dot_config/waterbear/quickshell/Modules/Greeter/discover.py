#!/usr/bin/env python3

import json
import subprocess
from pathlib import Path

from gi.repository import GLib


def discover_users():
    limits = {"UID_MIN": 1000, "UID_MAX": 60000}

    for line in Path("/etc/login.defs").read_text().splitlines():
        fields = line.split("#", 1)[0].split()
        if len(fields) == 2 and fields[0] in limits:
            limits[fields[0]] = int(fields[1])

    users = []

    for line in subprocess.check_output(
        ["getent", "passwd"], text=True
    ).splitlines():
        name, _, uid, _, _, _, shell = line.split(":")
        uid = int(uid)

        if name == "root" or (
            limits["UID_MIN"] <= uid <= limits["UID_MAX"]
            and Path(shell).name not in ("nologin", "false")
        ):
            users.append(name)

    return sorted(set(users))


def discover_sessions():
    sessions = []
    group = "Desktop Entry"

    for path in sorted(
        Path("/usr/share/wayland-sessions").glob("*.desktop")
    ):
        entry = GLib.KeyFile()

        try:
            entry.load_from_file(str(path), GLib.KeyFileFlags.NONE)

            keys, _ = entry.get_keys(group)

            if "Hidden" in keys and entry.get_boolean(group, "Hidden"):
                continue

            name = entry.get_locale_string(group, "Name", None)
            command = entry.get_string(group, "Exec")

            _, argv = GLib.shell_parse_argv(command)

            if not argv or any("%" in arg for arg in argv):
                continue

            sessions.append({
                "id": path.stem,
                "name": name,
                "command": argv,
            })

        except GLib.Error:
            continue

    return sessions


if __name__ == "__main__":
    print(json.dumps({
        "users": discover_users(),
        "sessions": discover_sessions(),
    }))
