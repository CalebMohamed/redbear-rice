import QtQuick
import Quickshell

import qs as Shell
import WallustTheme

import "../../Components"
import "../../Services"

Rectangle {
  id: root

  required property CentreControls keyboardScope

  property alias selectedIndex: list.currentIndex
  property bool searching: false

  radius: Shell.Style.cornerRadius
  color: Colors.background
  opacity: 0.85

  MouseArea {
    anchors.fill: parent
    onClicked: mouse => mouse.accepted = true
  }

  Column {
    anchors.fill: parent
    anchors.margins: 20
    spacing: 12

    // Header ------------------------------------------------------------

    Item {
      width: parent.width
      height: 36

      Text {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter

        text: "clipboard"
        color: Colors.text
        font: Shell.Style.h1Font
      }

      ActionText {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter

        text: "search /"
        textItem.color: hovered
        ? Colors.text
        : Colors.textMuted

        textItem.font: Shell.Style.uiFont

        onClicked: root.beginSearch()
      }
    }

    // Search ------------------------------------------------------------

    Rectangle {
      id: searchBar

      width: parent.width
      height: 40

      radius: 10
      color: Colors.backgroundAlt

      border.width: 1
      border.color: root.searching
      ? Colors.accent
      : Colors.textMuted

      Text {
        anchors.fill: parent
        anchors.margins: 10

        visible: searchInput.text.length === 0
        text: "search clipboard..."
        color: Colors.textMuted
        font: Shell.Style.uiFont
      }

      TextInput {
        id: searchInput

        anchors.fill: parent
        anchors.margins: 10

        color: Colors.text
        font: Shell.Style.uiFont

        clip: true
        selectByMouse: true

        text: ClipboardService.query

        onTextEdited: {
          ClipboardService.query = text
          root.selectFirst()
        }

        onActiveFocusChanged: {
          if (activeFocus)
          root.searching = true
        }

        Keys.onEscapePressed: root.endSearch()
        Keys.onReturnPressed: root.endSearch()
        Keys.onEnterPressed: root.endSearch()

        Keys.onUpPressed: root.moveSelection(-1)
        Keys.onDownPressed: root.moveSelection(1)

        Keys.onTabPressed: {
          root.endSearch()
          CentreService.togglePanel()
        }
      }
    }

    // Summary -----------------------------------------------------------

    Text {
      id: summary

      width: parent.width

      text: `${list.count} entries`
      color: Colors.textMuted
      font: Shell.Style.uiFont
    }

    // Clipboard history -------------------------------------------------

    ListView {
      id: list

      width: parent.width
      height: parent.height - y

      clip: true
      spacing: 8

      model: ClipboardService.model

      onCurrentIndexChanged: {
        if (currentIndex >= 0)
        positionViewAtIndex(currentIndex, ListView.Contain)
      }

      delegate: Rectangle {
        id: entry

        required property var modelData
        required property int index

        width: list.width
        height: preview.implicitHeight + 24

        radius: 10

        color: list.currentIndex === index
        ? Colors.background
        : Colors.backgroundAlt

        border.width: 1
        border.color: list.currentIndex === index
        ? Colors.accent
        : Colors.textMuted

        MouseArea {
          anchors.fill: parent

          onClicked: {
            list.currentIndex = entry.index
            root.endSearch()
          }

          onDoubleClicked: {
            list.currentIndex = entry.index
            root.activateSelected()
          }
        }

        Text {
          id: preview

          anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: 12
          }

          text: entry.modelData.preview
          textFormat: Text.PlainText

          color: Colors.text
          font: Shell.Style.contentFont

          wrapMode: Text.Wrap
          maximumLineCount: 5
          elide: Text.ElideRight
        }
      }
    }
  }

  // Navigation API ------------------------------------------------------

  function selectFirst() {
    list.currentIndex = list.count > 0 ? 0 : -1
  }

  function selectLast() {
    list.currentIndex = list.count - 1
  }

  function moveSelection(delta) {
    if (list.count === 0)
    return

    list.currentIndex = Math.max(
      0,
      Math.min(list.count - 1, list.currentIndex + delta)
    )
  }

  function selectedRecord() {
    if (list.currentIndex < 0 || list.currentIndex >= list.count)
    return null

    return ClipboardService.model.values[list.currentIndex]
  }

  // Clipboard actions ---------------------------------------------------

  function activateSelected() {
    const record = selectedRecord()

    if (!record)
    return

    ClipboardService.copy(record.recordId)
    CentreService.closeCentre()
  }

  function deleteSelected() {
    const record = selectedRecord()

    if (record)
    ClipboardService.remove(record.recordId)
  }

  // Search --------------------------------------------------------------

  function beginSearch() {
    searching = true
    searchInput.forceActiveFocus()
  }

  function endSearch() {
    searching = false
    keyboardScope.forceActiveFocus()
  }

  function clearSearch() {
    ClipboardService.query = ""
    selectFirst()
    endSearch()
  }

  // Focus ---------------------------------------------------------------

  onVisibleChanged: {
    if (visible) {
      selectFirst()
      Qt.callLater(root.endSearch)
    }
  }
}
