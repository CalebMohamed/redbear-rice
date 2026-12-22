import QtQuick
import Quickshell

import WallustTheme
import qs as Shell

import "../../Services/"

Text {
  function icon(p,c) {
    return p === null ? ""
    : c ? ""
    : p < 20 ? ""
    : p < 40 ? ""
    : p < 60 ? ""
    : p < 80 ? ""
    : ""
  }

  function colour(p,c) {
    return p === null ? Colors.textMuted
    : c ? Colors.accent
    : p < 10 ? Colors.urgent
    : Colors.text
  }

  text: `${icon(Power.percentage, Power.charging)}`
  font: Shell.Style.iconFont
  color: colour(Power.percentage, Power.charging)
}
