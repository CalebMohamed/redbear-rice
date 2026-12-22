import QtQml
import Quickshell

import qs.Components.Auth

Scope {
  id: root

  enum SelectionMode {
    Password,
    User,
    Session
  }

  property string defaultUsername: ""
  property string defaultSession: ""

  property string username: defaultUsername
  property string session: defaultSession

  property int selectionMode: GreeterContext.Password
  property int selectionIndex: 0

  readonly property var users: discovery.users
  readonly property var sessions: discovery.sessions

  readonly property var selectedSession:
  sessions.find(s => s.id === session) ?? null

  readonly property var options:
  selectionMode === GreeterContext.User
  ? users
  : sessions.map(s => s.name)

  readonly property int state: _state

  readonly property bool ready:
  authenticator.available &&
  discovery.ready &&
  users.includes(username) &&
  selectedSession !== null

  readonly property bool canSelect:
  state !== AuthState.Authenticating &&
  state !== AuthState.Authenticated &&
  !authenticator.active &&
  discovery.ready

  readonly property string errorMessage:
  discovery.errorMessage || authenticator.errorMessage

  property int _state: AuthState.Idle

  Discovery {
    id: discovery

    onReadyChanged: {
      if (!ready)
      return

      if (!root.users.includes(root.username))
      root.username = root.users[0] ?? ""

      if (!root.selectedSession)
      root.session = root.sessions[0]?.id ?? ""
    }
  }

  GreetdAuthenticator {
    id: authenticator

    username: root.username
    command: root.selectedSession?.command ?? []

    onAuthenticated: {
      root._state = AuthState.Authenticated
      authenticator.launch()
    }

    onFailed: {
      root._state = AuthState.Error
    }
  }

  GreeterSurface {
    context: root
  }

  function select(mode) {
    if (!canSelect)
    return

    if (selectionMode === mode) {
      cancelSelection()
      return
    }

    selectionMode = mode

    selectionIndex = Math.max(0,
      mode === GreeterContext.User
      ? users.indexOf(username)
      : sessions.findIndex(s => s.id === session)
    )
  }

  function cycle(delta) {
    if (selectionMode === GreeterContext.Password ||
    options.length === 0)
    return

    selectionIndex =
    (selectionIndex + delta + options.length) % options.length
  }

  function confirmSelection() {
    if (!canSelect || options.length === 0)
    return

    switch (selectionMode) {
      case GreeterContext.User:
      username = users[selectionIndex]
      break

      case GreeterContext.Session:
      session = sessions[selectionIndex].id
      break
    }

    cancelSelection()
    _state = AuthState.Idle
  }

  function cancelSelection() {
    selectionMode = GreeterContext.Password
  }

  function authenticate(password) {
    if (!ready || authenticator.active ||
    selectionMode !== GreeterContext.Password ||
    state === AuthState.Authenticating ||
    state === AuthState.Authenticated)
    return

    _state = AuthState.Authenticating

    if (!authenticator.authenticate(password))
    _state = AuthState.Error
  }
}
