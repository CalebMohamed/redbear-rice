import QtQuick
import Quickshell
import Quickshell.Wayland

import qs as Shell
import WallustTheme

import "../../Components"
import "../../Services"

PanelWindow {
  id: root

  visible: CentreService.centreOpen
  focusable: CentreService.centreOpen
  aboveWindows: true

  anchors {
    left: true
    right: true
    top: true
    bottom: true
  }

  exclusionMode: ExclusionMode.Ignore

  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus:
  CentreService.centreOpen
  ? WlrKeyboardFocus.Exclusive
  : WlrKeyboardFocus.None

  color: "transparent"

  CentreControls {
    id: controls

    anchors.fill: parent
    focus: CentreService.centreOpen

    panel: panelLoader.item
  }

  // Backdrop
  Rectangle {
    anchors.fill: parent

    color: Colors.accent
    opacity: 0.25

    MouseArea {
      anchors.fill: parent
      onClicked: CentreService.closeCentre()
    }
  }

  Loader {
    id: panelLoader

    width: parent.width * 0.4

    anchors {
      top: parent.top
      right: parent.right
      bottom: parent.bottom

      topMargin: 15 + Shell.Style.borderSize
      rightMargin: 15 + Shell.Style.borderSize
      bottomMargin: 15 + Shell.Style.borderSize
    }

    sourceComponent: CentreService.panelMode === "clipboard"
    ? clipboardComponent
    : notificationComponent
  }

  Component {
    id: notificationComponent

    NotificationPanel {
      keyboardScope: controls
    }
  }

  Component {
    id: clipboardComponent

    ClipboardPanel {
      keyboardScope: controls
    }
  }

  BentoDisplay {
    id: bento
  }
}
