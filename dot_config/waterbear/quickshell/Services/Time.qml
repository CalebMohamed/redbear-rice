pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
  id: root

  readonly property string dateTime: Qt.formatDateTime(clock.date, "ddd d MMM | HH:mm")
  readonly property string date: Qt.formatDateTime(clock.date, "d MMM")
  readonly property string time: Qt.formatDateTime(clock.date, "HH:mm")

  // is also responsible for whether the clock is showing at the top of the screen
  // and determines which screen the clock should open on
  property alias clockOpen: state.clockOpen
  property alias screen: state.screen

  PersistentProperties {
    id: state
    reloadableId: "time"

    property bool clockOpen: false
    property var screen: null
  }

  signal clockOpened()

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  // Public mutations ----------------------------------------------------

  function openClock() {
    // works out which hyprland monitor is focused
    const monitor = Hyprland.focusedMonitor

    if (monitor !== null) {
      for (const _screen of Quickshell.screens) {
        const hm = Hyprland.monitorFor(_screen)

        if (hm !== null && hm.id === monitor.id) {
          screen = _screen
          break
        }
      }
    }

    clockOpen = true
    clockOpened()
  }

  function closeClock() {
    clockOpen = false
  }

  function toggleClock() {
    if (clockOpen)
    closeClock()
    else
    openClock()
  }
}
