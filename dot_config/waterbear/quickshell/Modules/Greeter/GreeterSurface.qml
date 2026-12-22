import Quickshell
import qs.Components.Auth

FloatingWindow {
  id: root

  required property GreeterContext context

  visible: true
  color: "transparent"

  fullscreen: true

  AuthView {
    anchors.fill: parent

    state: root.context.state
    ready: root.context.ready
    errorMessage: root.context.errorMessage
    username: root.context.username

    showAudio: false
    waitingMessage: "Waiting for greetd..."

    onSubmit: password => root.context.authenticate(password)
  }
}

// import Quickshell
// import Quickshell.Wayland
// 
// import qs.Components.Auth
// 
// PanelWindow {
//   id: root
// 
//   required property GreeterContext context
// 
//   anchors {
//     top: true
//     bottom: true
//     left: true
//     right: true
//   }
// 
//   exclusionMode: ExclusionMode.Ignore
// 
//   WlrLayershell.layer: WlrLayer.Overlay
//   WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
// 
//   AuthView {
//     anchors.fill: parent
// 
//     state: root.context.state
//     ready: root.context.ready
//     errorMessage: root.context.errorMessage
//     username: root.context.username
// 
//     showAudio: false
//     waitingMessage: "Waiting for greetd..."
// 
//     onSubmit: password => root.context.authenticate(password)
//   }
// }
