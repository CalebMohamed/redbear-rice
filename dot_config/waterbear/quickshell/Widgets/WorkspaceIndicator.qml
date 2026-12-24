import QtQuick
import Quickshell.Hyprland
import WallustTheme

Grid {
  id: root

  property bool isVertical: false
  property int workspaces: 10

  columns: isVertical ? 1 : workspaces
  rows: isVertical ? workspaces : 1
  spacing: 3

  Repeater {
    model: workspaces

    delegate: Rectangle {
      readonly property int wsId: index + 1

      readonly property bool isFocused: Hyprland.focusedMonitor
        && Hyprland.focusedMonitor.activeWorkspace
        && Hyprland.focusedMonitor.activeWorkspace.id === wsId

      readonly property bool isPopulated: Hyprland.workspaces.values.some(
        ws => ws.id === wsId
      )

      width: root.isVertical ? 12 : (isFocused ? 12 : 10)
      height: root.isVertical ? (isFocused ? 12 : 10) : 12
      radius: isFocused ? 6 : 3

      transform: Translate {
        // x: root.isVertical && isFocused ? 1 : 0 no transform on vertical
        y: !root.isVertical && isFocused ? -1 : 0

        // Behavior on x { NumberAnimation { duration: 200 } }
        Behavior on y { NumberAnimation { duration: 200 } }
      }

      Behavior on width { NumberAnimation { duration: 200 } }
      Behavior on height { NumberAnimation { duration: 200 } }
      Behavior on radius { NumberAnimation { duration: 200 } }
      Behavior on color { ColorAnimation { duration: 300 } }

      color: isFocused ? Colors.accent
        : isPopulated ? Colors.textMuted
        : Colors.backgroundAlt
    }
  }
}
