import QtQml
import Quickshell

import qs.Components.Auth

Scope {
  id: root

  property string username: "caleb"

  readonly property int state: _state
  readonly property bool ready: authenticator.available
  readonly property string errorMessage: authenticator.errorMessage

  property int _state: AuthState.Idle

  GreetdAuthenticator {
    id: authenticator

    username: root.username

    onAuthenticated: {
      root._state = AuthState.Authenticated
      authenticator.launch()
    }

    onFailed: {
      root._state = AuthState.Error
    }
  }

  // this is for cage which doesn't support multiple screens
  GreeterSurface{
    context: root
  }

  // this is for hyprland which has multiple screens
  // Variants {
  //   model: Quickshell.screens

  //   GreeterSurface {
  //     required property var modelData

  //     screen: modelData
  //     context: root
  //   }
  // }

  function authenticate(password) {
    if (!ready || authenticator.active ||
    state === AuthState.Authenticating ||
    state === AuthState.Authenticated)
    return

    _state = AuthState.Authenticating

    if (!authenticator.authenticate(password))
    _state = AuthState.Error
  }
}
