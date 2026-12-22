import QtQml
import Quickshell.Services.Greetd

QtObject {
  id: root

  required property string username

  property list<string> command: [
    "/home/caleb/.local/bin/start-session",
    "waterbear"
  ]

  readonly property bool available: Greetd.available
  readonly property bool active: Greetd.state !== GreetdState.Inactive
  readonly property string errorMessage: _errorMessage

  property string _password: ""
  property string _errorMessage: ""

  signal authenticated()
  signal failed()

  property Connections connection: Connections {
    target: Greetd

    function onAuthMessage(message, error, responseRequired, echoResponse) {
      if (!responseRequired)
      return

      if (echoResponse || root._password.length === 0) {
        Greetd.cancelSession()
        root.fail("Unsupported authentication prompt")
        return
      }

      Greetd.respond(root._password)
      root._password = ""
    }

    function onAuthFailure(message) {
      root.fail(message)
    }

    function onError(error) {
      root.fail(error)
    }

    function onReadyToLaunch() {
      root._password = ""
      root._errorMessage = ""
      root.authenticated()
    }
  }

  function fail(message) {
    _password = ""
    _errorMessage = message
    failed()
  }

  function authenticate(password) {
    if (!available || active)
    return false

    _password = password
    _errorMessage = ""

    Greetd.createSession(username)
    return true
  }

  function launch() {
    Greetd.launch(command)
  }
}
