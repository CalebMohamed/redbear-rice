import QtQuick
import Quickshell
import Quickshell.Wayland

import qs as Shell
import WallustTheme

import "../../Services"

PanelWindow {
  id: root

  readonly property bool opened: LauncherService.launcherOpen

  visible: opened || panel.opacity > 0
  focusable: opened
  aboveWindows: true

  anchors {
    left: true
    right: true
    top: true
    bottom: true
  }

  exclusionMode: ExclusionMode.Ignore

  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: opened
  ? WlrKeyboardFocus.Exclusive
  : WlrKeyboardFocus.None

  color: "transparent"

  onOpenedChanged: {
    if (opened)
    Qt.callLater(() => controls.reset())
  }

  // Backdrop ----------------------------------------------------------

  Rectangle {
    anchors.fill: parent
    color: Colors.accent
    opacity: panel.opacity * 0.15

    MouseArea {
      anchors.fill: parent
      onClicked: LauncherService.close()
    }
  }

  // Launcher panel ----------------------------------------------------
  LauncherControls {
    id: controls 

    anchors.fill: parent
    focus: root.opened
    searchInput: search

    Rectangle {
      id: panel

      anchors.centerIn: parent

      width: Shell.Style.uiFont.pixelSize * 36
      height: content.implicitHeight + 24

      color: Colors.background
      radius: Shell.Style.cornerRadius

      opacity: root.opened ? 1 : 0

      Behavior on opacity {
        NumberAnimation { duration: 150 }
      }

      transform: Translate {
        y: root.opened ? 0 : 80

        Behavior on y {
          NumberAnimation {
            duration: 220
            easing.type: Easing.OutCubic
          }
        }
      }

      // Prevent clicks passing through to backdrop.
      MouseArea {
        anchors.fill: parent
      }

      Column {
        id: content

        anchors {
          left: parent.left
          right: parent.right
          top: parent.top
          margins: 12
        }

        spacing: 10

        // Search bar ----------------------------------------------------

        Item {
          width: parent.width
          height: Shell.Style.uiFont.pixelSize * 2.5

          Text {
            anchors {
              left: search.left
              verticalCenter: search.verticalCenter
            }

            visible: search.text.length === 0
            text: LauncherService.provider?.placeholder ?? ""

            font: Shell.Style.uiFont
            color: Colors.text
            opacity: 0.4
          }

          TextInput {
            id: search

            anchors {
              left: parent.left
              right: modeLabel.left
              rightMargin: 12
              verticalCenter: parent.verticalCenter
            }

            font: Shell.Style.uiFont
            color: Colors.text
            clip: true
            selectByMouse: true

            text: LauncherService.query
            onTextEdited: LauncherService.query = text

            // basically disabled and makes the cursor disappear when in insertMode
            readOnly: !controls.insertMode
            cursorVisible: controls.insertMode && activeFocus

            Keys.priority: Keys.BeforeItem
            Keys.onPressed: event => controls.handleKey(event)
          }

          Text {
            id: modeLabel

            anchors {
              right: parent.right
              verticalCenter: parent.verticalCenter
            }

            text: LauncherService.provider?.name ?? ""
            font: Shell.Style.uiFont
            color: Colors.accent
            opacity: 0.7
          }
        }

        Rectangle {
          width: parent.width
          height: 1
          color: Colors.accent
          opacity: 0.3
        }

        // Results -------------------------------------------------------

        ListView {
          id: resultsView

          width: parent.width

          readonly property int rowHeight:
          Math.round(Shell.Style.uiFont.pixelSize * 2.4)

          height: rowHeight * 7

          clip: true
          interactive: false

          model: LauncherService.results
          currentIndex: LauncherService.selectedIndex

          onCurrentIndexChanged: {
            if (currentIndex >= 0)
            positionViewAtIndex(currentIndex, ListView.Contain)
          }

          delegate: Rectangle {
            id: result

            required property var modelData
            required property int index

            readonly property bool selected:
            index === LauncherService.selectedIndex

            width: resultsView.width
            height: resultsView.rowHeight
            radius: 5

            color: selected ? Colors.accent : "transparent"

            Text {
              anchors {
                left: parent.left
                right: parent.right
                margins: 10
                verticalCenter: parent.verticalCenter
              }

              text: result.modelData.name
              font: Shell.Style.uiFont
              color: result.selected
              ? Colors.background
              : Colors.text

              elide: Text.ElideRight
            }

            MouseArea {
              anchors.fill: parent

              onClicked: {
                LauncherService.selectedIndex = result.index
                LauncherService.launchSelected()
              }
            }
          }

          Text {
            anchors.centerIn: parent
            visible: resultsView.count === 0

            text: "no results"
            font: Shell.Style.uiFont
            color: Colors.text
            opacity: 0.5
          }
        }

        Text {
          text: (controls.insertMode ? "insert | esc normal · ↑↓ move" : "normal | esc exit · jk/↑↓ move")
          + (LauncherService.canSwitchProvider ? " · tab ↔ mode" : "")
          font: Shell.Style.uiFont
          color: Colors.text
          opacity: 0.4
        }
      }
    }
  }
}
