pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property var externalMonitors: []

  readonly property bool connected:
    externalMonitors.length > 0

  readonly property int count:
    externalMonitors.length

  function refresh(): void {
    if (!query.running)
      query.running = true
  }

  Process {
    id: query
    command: ["hyprctl", "-j", "monitors", "all"]

    stdout: StdioCollector {
      onStreamFinished: {
        try {
          const monitors = JSON.parse(text)

          root.externalMonitors = monitors.filter(m => {
            const name = m.name || ""

            return !name.startsWith("eDP")
              && !name.startsWith("LVDS")
              && !name.startsWith("DSI")
              && !m.disabled
          })
        } catch (error) {
          console.warn("Monitor query failed:", error)
        }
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
