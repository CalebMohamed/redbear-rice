pragma Singleton

import Quickshell
import Quickshell.Io

LauncherProvider {
  id: root

  name: "commands"
  placeholder: "search commands..."

  onPrepare: {
    if (!scanner.running)
    scanner.running = true
  }

  onExecute: item => Quickshell.execDetached([item.name])

  property Process scanner: Process {
    command: [
      "bash", "-c",
      "compgen -c | sort -u | while IFS= read -r cmd; do " +
      "type -P -- \"$cmd\" >/dev/null && printf '%s\\n' \"$cmd\"; done"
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
