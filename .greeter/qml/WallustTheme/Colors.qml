pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property var _palette: ({})

  FileView {
    path: "/var/lib/greetd/theme/colors.json"
    watchChanges: true

    onFileChanged: reload()

    onLoaded: {
      try {
        root._palette = JSON.parse(text())
      } catch (error) {
        console.warn("Invalid greeter palette:", error)
      }
    }
  }

  function colour(key, fallback) {
    const value = _palette?.[key]

    return typeof value === "string" &&
      /^#[0-9a-fA-F]{6}$/.test(value)
      ? value
      : fallback
  }

  // Semantic colours
  readonly property color background: colour("background", "#221F1F")
  readonly property color backgroundAlt: colour("backgroundAlt", "#2D2A2A")
  readonly property color surface: colour("surface", "#383535")
  readonly property color text: colour("text", "#E4DED5")
  readonly property color textMuted: colour("textMuted", "#ABA7A0")
  readonly property color accent: colour("accent", "#7F8F77")
  readonly property color urgent: colour("urgent", "#9F826D")

  // Dark colours
  readonly property color regular0: colour("regular0", "#4E4B4A")
  readonly property color regular1: colour("regular1", "#574D4B")
  readonly property color regular2: colour("regular2", "#4B5E61")
  readonly property color regular3: colour("regular3", "#867160")
  readonly property color regular4: colour("regular4", "#727E6D")
  readonly property color regular5: colour("regular5", "#519296")
  readonly property color regular6: colour("regular6", "#918574")
  readonly property color regular7: colour("regular7", "#D0C7BB")

  // Light colours
  readonly property color bright0: colour("bright0", "#918B83")
  readonly property color bright1: colour("bright1", "#605451")
  readonly property color bright2: colour("bright2", "#526A6E")
  readonly property color bright3: colour("bright3", "#9F826D")
  readonly property color bright4: colour("bright4", "#7F8F77")
  readonly property color bright5: colour("bright5", "#37A1A8")
  readonly property color bright6: colour("bright6", "#B1A087")
  readonly property color bright7: colour("bright7", "#D0C7BB")
}
