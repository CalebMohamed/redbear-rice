pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property bool connected: false
  readonly property bool busy: toggleProcess.running

  function toggle(): void {
    if (busy)
      return

    toggleProcess.command = [
      "sudo", "-n", "wg-quick",
      connected ? "down" : "up", "wg0"
    ]
    toggleProcess.running = true
  }

  Process {
    id: toggleProcess

    onExited: (exitCode, exitStatus) => {
      if (exitCode !== 0)
        console.warn("WireGuard command failed:", exitCode)

      statusProcess.running = true
    }
  }

  Process {
    id: statusProcess

    command: ["ip", "link", "show", "dev", "wg0"]
    running: true

    onExited: (exitCode, exitStatus) => {
      root.connected = exitCode === 0
    }
  }

  Timer {
    interval: 2000
    running: true
    repeat: true

    onTriggered: statusProcess.running = true
  }
}
