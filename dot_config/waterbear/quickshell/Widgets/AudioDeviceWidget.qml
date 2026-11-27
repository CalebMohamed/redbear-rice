import QtQuick

import qs as Shell
import WallustTheme

import "../Services"

Item {
  id: root

  readonly property var devices: Audio.outputDevices

  // Prefer the selected peripheral.
  readonly property var device: {
    if (devices.length === 0)
      return null

    return devices.find(d => d.selected) || devices[0]
  }

  readonly property bool active: device !== null

  // Presentation belongs entirely to the widget.
  readonly property string icon: {
    if (!device)
      return ""

    return device.type === "bluetooth" ? "󰂯" : "󰋋"
  }

  readonly property string deviceName: {
    if (!device)
      return ""

    if (device.type === "headphones")
      return "Headphones"

    return device.name
  }

  readonly property string status:
    device && device.selected ? "Active" : "Not selected"

  implicitHeight: content.implicitHeight
  implicitWidth: active ? content.implicitWidth : 0

  clip: true

  Behavior on implicitWidth {
    NumberAnimation {
      duration: 200
      easing.type: Easing.OutCubic
    }
  }

  Row {
    id: content

    spacing: 6

    Text {
      text: root.icon
      font: Shell.Style.uiFont
      color: Colors.accent
    }

    Text {
      text: root.deviceName
      font: Shell.Style.uiFont
      color: Colors.text
    }

    Text {
      text: root.status
      font: Shell.Style.uiFont
      color: root.device && root.device.selected
        ? Colors.accent
        : Colors.text
      opacity: 0.7
    }
  }
}
