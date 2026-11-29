import QtQuick

import qs as Shell
import WallustTheme

Item {
  id: root

  property bool shown: true
  property string text: ""
  property bool highlighted: false
  property bool filled: false

  implicitHeight: background.implicitHeight
  implicitWidth: shown ? background.implicitWidth : 0

  clip: true
  visible: shown

  Behavior on implicitWidth {
    NumberAnimation {
      duration: 200
      easing.type: Easing.OutCubic
    }
  }

  Rectangle {
    id: background

    radius: 6
    color: root.filled ? Colors.textMuted : "transparent"

    implicitWidth: label.implicitWidth + 12
    implicitHeight: label.implicitHeight + 4

    Text {
      id: label

      anchors.centerIn: parent

      text: root.text
      font: Shell.Style.uiFont

      color: root.highlighted ? Colors.accent
      : root.filled ? Colors.background
      : Colors.text
    }
  }
}
