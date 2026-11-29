import QtQuick
import Quickshell.Services.UPower

import qs as Shell
import WallustTheme

import "../Services"
import "../Components"

ActionText {
  id: root

  text: {
    switch (PowerMode.profile) {
      case PowerProfile.PowerSaver:
      return "󰌪"
      case PowerProfile.Performance:
      return ""
      case PowerProfile.Balanced:
      return "󰗑"
      default:
      return "󰂑"
    }
  }

  textItem.font: Shell.Style.uiFont
  textItem.color: hovered ? Colors.accent : Colors.text
  onClicked: PowerMode.cycle()
}
