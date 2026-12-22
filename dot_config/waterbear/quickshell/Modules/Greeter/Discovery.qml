import QtQuick
import Quickshell
import Quickshell.Io

Scope {
  id: root

  readonly property var users: _users
  readonly property var sessions: _sessions
  readonly property bool ready: _ready
  readonly property string errorMessage: _errorMessage

  property var _users: []
  property var _sessions: []
  property bool _ready: false
  property string _errorMessage: ""

  Process {
    command: [
      "/usr/bin/python3",
      Qt.resolvedUrl("discover.py").toString().replace(/^file:\/\//, "")
    ]

    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        try {
          const data = JSON.parse(text)

          root._users = data.users
          root._sessions = data.sessions
          root._ready = true
        } catch (error) {
          root._errorMessage = "Invalid discovery response"
        }
      }
    }

    onExited: (exitCode, exitStatus) => {
      if (exitCode !== 0) {
        root._ready = false
        root._errorMessage = "Session discovery failed"
      }
    }
  }
}
