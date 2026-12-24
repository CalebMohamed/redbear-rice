pragma Singleton

import Quickshell
import Quickshell.Io

LauncherProvider {
  id: root

  name: "wallpapers"
  placeholder: "select wallpaper..."

  onPrepare: {
    if (!scanner.running)
    scanner.running = true
  }

  onExecute: item => {
    Quickshell.execDetached(["set-background", item.name])
  }

  property Process scanner: Process {
    command: [
      "find",
      Quickshell.env("HOME") + "/Pictures/wallpapers",
      "-maxdepth", "1",
      "-type", "f",
      "-printf", "%f\\n"
    ]

    stdout: StdioCollector {
      onStreamFinished: {
        root.items = text
        .split("\n")
        .filter(name => name.length > 0)
        .map(name => ({ name: name }))
      }
    }
  }
}
