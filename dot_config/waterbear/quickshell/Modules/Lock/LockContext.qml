import QtQml
import Quickshell
import Quickshell.Wayland

import "../../Components/Auth"

QtObject {
  id: root

  readonly property int state: _state
  readonly property string errorMessage: authenticator.errorMessage
  readonly property bool secure: sessionLock.secure

  property int _state: AuthState.Idle

  property PamAuthenticator authenticator: PamAuthenticator {
    onAuthenticated: {
      root._state = AuthState.Authenticated
    }

    onFailed: {
      root._state = AuthState.Error
    }
  }

  property WlSessionLock sessionLock: WlSessionLock {
    locked: root.state !== AuthState.Authenticated

    surface: Component {
      LockSurface {
        state: root.state
        errorMessage: root.errorMessage
        secure: root.secure

        onSubmit: password => root.authenticate(password)
      }
    }
  }

  function authenticate(password) {
    if (!root.secure)
      return

    if (root.state === AuthState.Authenticating ||
        root.state === AuthState.Authenticated)
      return

    root._state = AuthState.Authenticating

    if (!authenticator.authenticate(password))
      root._state = AuthState.Error
  }
}
