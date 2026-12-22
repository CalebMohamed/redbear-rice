import QtQuick
import Quickshell
import qs.Components.Auth

FloatingWindow {
  id: root

  required property GreeterContext context

  visible: true
  fullscreen: true
  color: "transparent"

  readonly property bool selecting:
  context.selectionMode !== GreeterContext.Password

  Shortcut {
    sequence: "Meta+U"
    enabled: root.context.canSelect

    onActivated: root.context.select(GreeterContext.User)
  }

  Shortcut {
    sequence: "Meta+S"
    enabled: root.context.canSelect

    onActivated: root.context.select(GreeterContext.Session)
  }

  AuthView {
    id: authView
    anchors.fill: parent

    state: root.context.state
    ready: root.context.ready
    errorMessage: root.context.errorMessage
    username: root.context.username

    sessionName: root.context.selectedSession?.name ?? ""
    selecting: root.selecting

    showAudio: false
    waitingMessage: "Waiting for greetd..."

    onSubmit: password => root.context.authenticate(password)
  }

  SelectionView {
    id: selector

    context: root.context
    visible: root.selecting

    anchors {
      left: parent.left
      bottom: parent.bottom
      leftMargin: 60
      bottomMargin: 140
    }
  }

  onSelectingChanged: {
    if (selecting)
    selector.forceActiveFocus()
    else
    authView.restorePasswordFocus()
  }
}
