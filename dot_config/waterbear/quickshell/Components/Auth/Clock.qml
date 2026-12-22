import QtQuick
import Quickshell

import WallustTheme
import qs as Shell

import "../../Services/"

Text {
  text: Time.time
  color: Colors.text
  font: Shell.Style.clockFont
}
