import QtQuick

import qs as Shell
import WallustTheme

import "../Services"
import "../Components"

ActionText {
  id: root

  text: Caffeine.active ? "󰅶" : "󰒲"
  textItem.font: Shell.Style.uiFont
  textItem.color: hovered ? Colors.accent
  : Caffeine.active ? Colors.accent
  : Colors.textMuted

  onClicked: Caffeine.toggle()
}
