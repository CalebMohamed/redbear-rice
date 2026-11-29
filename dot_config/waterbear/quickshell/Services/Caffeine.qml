
pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland

Singleton {
  id: root

  property bool active: false
  property var inhibitorWindow: null

  IdleInhibitor {
    window: root.inhibitorWindow
    enabled: root.active && root.inhibitorWindow !== null
  }

  // Public mutations --------------------------------------------

  function setActive(value: bool): void {
    active = value
  }

  function toggle(): void {
    setActive(!active)
  }

  function enable(): void {
    setActive(true)
  }

  function disable(): void {
    setActive(false)
  }
}
