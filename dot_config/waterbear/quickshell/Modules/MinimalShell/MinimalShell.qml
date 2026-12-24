import QtQuick
import Quickshell
import Quickshell.Wayland

import qs as Shell
import WallustTheme

import "../../Widgets/"
import "../../Components/"

Scope {
  id: root

  required property var screen
  property var showPalette: false

  PanelWindow {
    screen: root.screen

    // for left-middle anchor
    anchors {
      left: true
    }

    margins {
      left: 8
    }

    exclusionMode: ExclusionMode.Ignore

    implicitHeight: leftBar.implicitHeight
    implicitWidth: Shell.Style.borderSize

    color: "transparent"

    Column {
      id: leftBar
      anchors.fill: parent
      spacing: 6

      // top bright pips
      PaletteDots {
        visible: root.showPalette
        anchors.horizontalCenter: parent.horizontalCenter
        isVertical: true
        isRegular: false
      }

      // middle ui pill
      Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter

        implicitHeight: widgets.implicitHeight + 20
        implicitWidth: Shell.Style.borderSize

        radius: Shell.Style.cornerRadius
        color: Colors.background

        Column {
          id: widgets

          anchors.centerIn: parent
          spacing: 12

          WorkspaceIndicator{
            isVertical: true
            anchors.horizontalCenter: parent.horizontalCenter
          }

          PowerWidget{
            anchors.horizontalCenter: parent.horizontalCenter
          }

          NotificationWidget{
            anchors.horizontalCenter: parent.horizontalCenter
          }
        }
      }

      // bottom dark pips
      PaletteDots {
        visible: root.showPalette
        anchors.horizontalCenter: parent.horizontalCenter
        isVertical: true
        isRegular: true
      }
    }
  }
}
