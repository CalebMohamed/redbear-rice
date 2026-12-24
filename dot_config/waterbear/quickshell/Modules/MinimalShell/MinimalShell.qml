import QtQuick
import Quickshell

import qs as Shell
import WallustTheme

import "../../Widgets/"

PanelWindow {
  id: root

  // for top left anchor
  // anchors {
  //   top: true
  //   left: true
  // }

  // margins {
  //   top: 8
  //   left: 8
  // }

  // for left-middle anchor
  anchors {
    left: true
  }

  margins {
    left: 8
  }

  exclusionMode: ExclusionMode.Ignore

  implicitHeight: widgets.implicitHeight + 20
  implicitWidth: Shell.Style.borderSize

  color: "transparent"

  Rectangle {
    anchors.fill: parent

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
}
