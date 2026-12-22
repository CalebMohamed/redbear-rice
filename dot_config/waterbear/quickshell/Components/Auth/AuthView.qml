import QtQuick
import QtQuick.Controls

import Quickshell
import WallustTheme
import qs as Shell

FocusScope {
  id: root

  required property int state
  required property bool ready
  required property string errorMessage
  required property string username

  property bool showAudio: true
  property string waitingMessage: "Securing..."

  signal submit(string password)

  // session and focus logic
  property string sessionName: ""
  property bool selecting: false

  function restorePasswordFocus() {
    passwordInput.forceActiveFocus()
  }

  onSelectingChanged: {
    passwordInput.clear()

    if (!selecting)
    restorePasswordFocus()
  }

  // background
  Rectangle {
    anchors.fill: parent
    color: Colors.background
  }

  // main content
  Column {
    anchors {
      verticalCenter: parent.verticalCenter
      left: parent.left
      leftMargin: 60
    }

    width: Math.min(parent.width - 60, 420)
    spacing: 10

    Clock {}

    // decorative row of circles
    Row {
      height: Shell.Style.passwordFont.pixelSize * 2
      spacing: Shell.Style.passwordFont.pixelSize

      Repeater {
        model: [
          Colors.bright1,
          Colors.bright3,
          Colors.bright4,
          Colors.bright5,
          Colors.text
        ]

        Rectangle {
          required property color modelData

          width: Shell.Style.passwordFont.pixelSize
          height: width
          radius: width / 2
          color: modelData
        }
      }
    }

    TextInput {
      id: passwordInput

      width: parent.width
      height: Shell.Style.passwordFont.pixelSize

      echoMode: TextInput.Password
      horizontalAlignment: TextInput.AlignLeft
      verticalAlignment: TextInput.AlignVCenter

      color: Colors.text
      font: Shell.Style.passwordFont

      enabled: root.ready &&
      (root.state === AuthState.Idle ||
      root.state === AuthState.Error)

      focus: true

      Keys.onEscapePressed: clear()
      Keys.onReturnPressed: submitPassword()
      Keys.onEnterPressed: submitPassword()

      function submitPassword() {
        if (!enabled || text.length === 0)
        return

        root.submit(text)
        clear()
      }

      onEnabledChanged: {
        if (enabled)
        forceActiveFocus()
      }
    }
  }

  // top right icons
  Row {
    anchors {
      right: parent.right
      top: parent.top
      rightMargin: 60
      topMargin: 60
    }

    spacing: 12

    // only loads the audio icon if enabled (the greeter won't)
    Loader {
      active: root.showAudio
      visible: active
      anchors.verticalCenter: parent.verticalCenter

      sourceComponent: AudioIcon {}
    }

    PowerIcon {
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  // username and session display
  Column {
    anchors {
      left: parent.left
      bottom: parent.bottom
      leftMargin: 60
      bottomMargin: 60
    }

    spacing: 6

    Text {
      text: root.username
      font: Shell.Style.passwordFont
      color: Colors.text
    }

    Text {
      visible: root.sessionName.length > 0
      text: root.sessionName
      font: Shell.Style.errorFont
      color: Colors.textMuted
    }
  }

  // status text
  Text {
    anchors {
      right: parent.right
      bottom: parent.bottom
      rightMargin: 60
      bottomMargin: 60
    }

    horizontalAlignment: Text.AlignRight

    text: {
      if (!root.ready)
      return root.waitingMessage

      switch (root.state) {
        case AuthState.Authenticating:
        return "Checking..."
        case AuthState.Error:
        return root.errorMessage
        default:
        return ""
      }
    }

    color: root.state === AuthState.Error
    ? Colors.urgent
    : Colors.textMuted

    font: Shell.Style.errorFont
    visible: text.length > 0
  }

  Component.onCompleted: {
    if (passwordInput.enabled)
    passwordInput.forceActiveFocus()
  }
}
