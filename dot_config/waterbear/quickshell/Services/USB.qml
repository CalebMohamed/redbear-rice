pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property int deviceCount: 0
  readonly property bool connected: deviceCount > 0

  function refresh(): void {
    if (!query.running)
      query.running = true
  }

  Process {
    id: query

    command: ["lsusb"]

    stdout: StdioCollector {
      onStreamFinished: {
        const count = text.split("\n")
          .filter(line =>
            line.trim().length > 0
            && !line.includes("root hub")
            && !line.includes("0c45:671b")
            && !line.includes("8087:0aaa")
          ).length

        root.deviceCount = Number(count)
      }
    }
  }

  Timer {
    interval: 3000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: root.refresh()
  }
}
