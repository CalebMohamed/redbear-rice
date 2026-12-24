import Quickshell
import QtQuick
import QtQuick.Layouts

import qs as Shell
import WallustTheme

Grid {
  id: root

  property bool isVertical: false
  columns: isVertical ? 1 : 8
  rows: isVertical ? 8 : 1

  readonly property int diameter: Shell.Style.h1Font.pixelSize
  spacing: diameter / 2

  property bool isRegular: false
  property bool hasBorder: true

  Repeater {
    model: isRegular ? [
      Colors.regular0,
      Colors.regular1,
      Colors.regular3,
      Colors.regular4,
      Colors.regular5,
      Colors.regular6,
      Colors.regular7,
    ]
    : [
      Colors.bright0,
      Colors.bright1,
      Colors.bright3,
      Colors.bright4,
      Colors.bright5,
      Colors.bright6,
      Colors.bright7,
    ]

    Rectangle {
      required property color modelData

      width: root.diameter
      height: width
      radius: root.diameter
      color: modelData

      border {
        width: root.hasBorder ? 4 : 0
        color: Colors.background
      }
    }
  }
}
