pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland

Singleton {
  id: root

  property alias enabled: state.enabled
  property alias showPalette: state.showPalette

  PersistentProperties {
    id: state
    reloadableId: "focusMode"

    property bool enabled: false
    property bool showPalette: false
  }

  property bool transitioning: false

  Timer {
    id: transitionTimer

    interval: 250
    repeat: false

    onTriggered: root.transitioning = false
  }

  // Public mutations --------------------------------------------
  function setEnabled(value: bool): void {
    if (enabled === value)
    return

    transitioning = true

    if (Time.clockOpen)
    Time.closeClock()

    OSD.closeAll()

    enabled = value
    transitionTimer.restart()
  }

  function toggle(): void {
    setEnabled(!enabled)
  }

  function enable(): void {
    setEnabled(true)
  }

  function disable(): void {
    setEnabled(false)
  }

  function togglePalette(): void {
    showPalette = !showPalette
  }
}
