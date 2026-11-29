import QtQuick

import qs as Shell
import WallustTheme

import "../Services"

Item {
  id: root

  readonly property var devices: Audio.outputDevices

  readonly property var device: {
    if (devices.length === 0)
    return null

    return devices.find(d => d.selected) || devices[0]
  }

  readonly property bool active: device !== null

  readonly property string icon: {
    if (!device)
    return ""

    return device.type === "bluetooth" ? "󰂯" : "󰋋"
  }

  readonly property string deviceName: {
    if (!device)
    return ""

    if (device.type === "headphones")
    return device.type

    return device.name
  }

  implicitHeight: background.implicitHeight
  implicitWidth: active ? background.implicitWidth : 0

  clip: true
  visible: active

  // this has some overlap with the StatusText component
  // but is different in that it has two text parts in a row
  
  // this makes the appearance animated
  Behavior on implicitWidth {
    NumberAnimation {
      duration: 200
      easing.type: Easing.OutCubic
    }
  }

  Rectangle {
    id: background

    radius: 6
    // makes the background disappear instantly so it isn't animated weirdly
    // when the text disappears
    color: root.device && root.device.selected
    ? Colors.textMuted
    : "transparent"

    implicitWidth: content.implicitWidth + 12
    implicitHeight: content.implicitHeight + 4

    Row {
      id: content

      anchors.centerIn: parent
      spacing: 6

      Text {
        text: root.icon
        font: Shell.Style.uiFont
        color: root.device && root.device.selected
        ? Colors.background
        : Colors.backgroundAlt
      }

      Text {
        text: root.deviceName.toLowerCase()
        font: Shell.Style.uiFont
        color: root.device && root.device.selected
        ? Colors.background
        : Colors.backgroundAlt
      }
    }
  }
}

