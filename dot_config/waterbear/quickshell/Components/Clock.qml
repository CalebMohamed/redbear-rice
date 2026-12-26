import QtQuick

import qs as Shell
import WallustTheme

import "../Services"
import "../Components"

EdgePopup {
  open: Time.clockOpen
  detached: FocusMode.enabled
  onCloseRequested: Time.closeClock()

  popupWidth: Shell.Style.uiFont.pixelSize * 16
  popupHeight: detached ? Shell.Style.borderSize : Shell.Style.uiFont.pixelSize * 1.25

  edge: EdgePopup.Edge.Top

  Item {
    anchors.centerIn: parent

    implicitWidth: dateTimeText.implicitWidth
    implicitHeight: dateTimeText.implicitHeight

    Text {
      id: dateTimeText
      anchors.fill: parent
      text: Time.dateTime
      font: Shell.Style.uiFont
      color: Colors.text
    }
  }
}
