pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property bool active: false

  function refresh(): void {
    if (!query.running)
      query.running = true
  }

  Process {
    id: query

    command: [
      "sh", "-c",
      "fuser /dev/video[0-9]* 2>/dev/null || true"
    ]

    stdout: StdioCollector {
      onStreamFinished: {
        root.active = text.trim().length > 0
      }
    }
  }

  Timer {
    interval: 2000
    running: true
    repeat: true
    triggeredOnStart: true

    onTriggered: root.refresh()
  }
}
