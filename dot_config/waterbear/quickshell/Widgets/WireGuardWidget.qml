import QtQuick

import qs as Shell
import WallustTheme

import "../Services"
import "../Components"

ActionText {
  id: root

  text: WireGuard.connected ? "󰒘" : "󰦞"
  enabled: !WireGuard.busy

  textItem.font: Shell.Style.uiFont
  textItem.color: hovered ? Colors.accent : Colors.text

  onClicked: WireGuard.toggle()
}
