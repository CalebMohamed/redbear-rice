pragma Singleton
import QtQml

QtObject {
  enum State {
    Idle,
    Authenticating,
    Error,
    Authenticated
  }
}
