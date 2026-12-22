import QtQuick
import Quickshell

import WallustTheme
import qs as Shell

import "../../Services/"

Text {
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

  text: icon
  font: Shell.Style.uiFont
  color: root.device && root.device.selected
  ? Colors.text
  : Colors.textMuted
}
