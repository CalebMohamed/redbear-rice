import Quickshell
import Quickshell.Wayland

import "../../Components/Auth"

WlSessionLockSurface {
  id: root

  required property int state
  required property bool secure
  required property string errorMessage

  signal submit(string password)

  AuthView {
    anchors.fill: parent

    state: root.state
    ready: root.secure
    errorMessage: root.errorMessage
    username: Quickshell.env("USER")

    onSubmit: password => root.submit(password)
  }
}
