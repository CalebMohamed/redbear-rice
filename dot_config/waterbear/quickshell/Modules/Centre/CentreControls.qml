import QtQuick
import Quickshell

import "../../Services"

FocusScope {
  id: root

  required property Item panel

  Keys.onPressed: event => {
    switch (event.key) {
      case Qt.Key_Escape:
        CentreService.closeCentre()
        break

      case Qt.Key_Tab:
        CentreService.togglePanel()
        break

      default:
        if (!panel)
          return

        switch (event.key) {
          case Qt.Key_Up:
          case Qt.Key_K:
            panel.moveSelection(-1)
            break

          case Qt.Key_Down:
          case Qt.Key_J:
            panel.moveSelection(1)
            break

          case Qt.Key_Home:
            panel.selectFirst()
            break

          case Qt.Key_End:
            panel.selectLast()
            break

          case Qt.Key_G:
            if (event.modifiers & Qt.ShiftModifier)
              panel.selectLast()
            else
              panel.selectFirst()
            break

          case Qt.Key_Return:
          case Qt.Key_Enter:
            panel.activateSelected()
            break

          default:
            event.accepted = CentreService.panelMode === "clipboard"
              ? handleClipboard(event)
              : handleNotifications(event)
            return
        }
    }

    event.accepted = true
  }

  function handleClipboard(event) {
    switch (event.key) {
      case Qt.Key_Slash:
        panel.beginSearch()
        return true

      case Qt.Key_D:
      case Qt.Key_Delete:
        panel.deleteSelected()
        return true

      default:
        return false
    }
  }

  function handleNotifications(event) {
    switch (event.key) {
      case Qt.Key_R:
        panel.toggleSelectedRead()
        return true

      case Qt.Key_U:
        panel.toggleSelectedUrgent()
        return true

      case Qt.Key_D:
        if (event.modifiers & Qt.ControlModifier)
          NotificationService.clearDismissed()
        else
          panel.dismissSelected()
        return true

      case Qt.Key_Delete:
        panel.dismissSelected()
        return true

      case Qt.Key_H:
        panel.toggleHistory()
        return true

      case Qt.Key_C:
        if (event.modifiers & Qt.ControlModifier) {
          panel.copySelected()
          return true
        }
        return false

      default:
        return false
    }
  }
}
