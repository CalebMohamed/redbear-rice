pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property var records: []
  property string query: ""

  readonly property ScriptModel model: ScriptModel {
    values: root.records.filter(record =>
      record.preview.toLowerCase().includes(
        root.query.toLowerCase()
      )
    )
  }

  // Backend -------------------------------------------------------------

  Process {
    id: listProcess
    command: ["cliphist", "list"]

    stdout: StdioCollector {
      onStreamFinished: {
        root.records = text.split("\n")
          .filter(line => line.includes("\t"))
          .map(line => {
            const separator = line.indexOf("\t")

            return {
              recordId: line.slice(0, separator),
              preview: line.slice(separator + 1)
            }
          })
      }
    }
  }

  Process {
    id: copyProcess
  }

  Process {
    id: deleteProcess

    onExited: (exitCode, exitStatus) => {
      root.refresh()
    }
  }

  // Public mutations ----------------------------------------------------

  function refresh() {
    if (!listProcess.running)
      listProcess.running = true
  }

  function makeReady() {
    query = ""
    refresh()
  }

  function copy(recordId) {
    if (copyProcess.running)
      return

    copyProcess.command = [
      "sh", "-c",
      'cliphist decode "$1" | wl-copy',
      "clipboard", String(recordId)
    ]

    copyProcess.running = true
  }

  function remove(recordId) {
    if (deleteProcess.running)
      return

    deleteProcess.command = [
      "sh", "-c",
      'printf "%s\\n" "$1" | cliphist delete',
      "clipboard", String(recordId)
    ]

    deleteProcess.running = true
  }

  Timer {
    interval: 1000
    repeat: true
    triggeredOnStart: true

    running: CentreService.centreOpen
    && CentreService.panelMode === "clipboard"

    onTriggered: root.refresh()
  }
}
