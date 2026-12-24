import QtQuick

import "../../Services"

FocusScope {
  id: root

  property bool insertMode: true
  required property Item searchInput

  function reset() {
    insertMode = true
    searchInput.forceActiveFocus()
  }

  function handleKey(event) {
    switch (event.key) {
      case Qt.Key_Escape:
      if (insertMode) {
        insertMode = false
        root.forceActiveFocus()
      } else {
        LauncherService.close()
      }
      break

      case Qt.Key_Tab:
      LauncherService.nextProvider()
      break

      case Qt.Key_Down:
      LauncherService.moveSelection(1)
      break

      case Qt.Key_Up:
      LauncherService.moveSelection(-1)
      break

      case Qt.Key_Return:
      case Qt.Key_Enter:
      LauncherService.launchSelected()
      break

      case Qt.Key_J:
      if (insertMode) return
      LauncherService.moveSelection(1)
      break

      case Qt.Key_K:
      if (insertMode) return
      LauncherService.moveSelection(-1)
      break

      case Qt.Key_I:
      if (insertMode) return
      reset()
      break

      default:
      return
    }

    event.accepted = true
  }

  Keys.onPressed: event => handleKey(event)
}
