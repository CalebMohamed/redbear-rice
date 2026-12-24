pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland

Singleton {
  id: root

  property bool enabled: false

  // Public mutations --------------------------------------------

  // this is here in case I want to add more functionality
  // in the future
  function setEnabled(value: bool): void {
    enabled = value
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
}
