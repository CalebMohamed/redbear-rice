pragma Singleton

import Quickshell
import Quickshell.Hyprland

Singleton {
  id: root

  // this service is the authorative source of
  // - whether the centre is open
  // - which panel is showing (notifications or clipboard)
  // - which screen the centre should open on
  property alias centreOpen: state.centreOpen
  property alias panelMode: state.panelMode
  property alias centreScreen: state.centreScreen

  PersistentProperties {
    id: state
    reloadableId: "centre"

    property bool centreOpen: false
    property string panelMode: "notifications"
    property var centreScreen: null
  }

  signal centreOpened()

  // Public mutations ----------------------------------------------------

  function openCentre() {
    // works out which hyprland monitor is focused
    const monitor = Hyprland.focusedMonitor

    if (monitor !== null) {
      for (const screen of Quickshell.screens) {
        const hm = Hyprland.monitorFor(screen)

        if (hm !== null && hm.id === monitor.id) {
          centreScreen = screen
          break
        }
      }
    }

    centreOpen = true
    preparePanel()
    centreOpened()
  }

  function closeCentre() {
    centreOpen = false
  }

  function toggleCentre() {
    if (centreOpen)
    closeCentre()
    else
    openCentre()
  }

  // control for switching between the notifications and clipboard panels.
  function setPanel(mode) {
    if (mode !== "notifications" && mode !== "clipboard")
    return

    panelMode = mode

    if (centreOpen)
    preparePanel()
  }

  function togglePanel() {
    setPanel(panelMode === "notifications"
    ? "clipboard"
    : "notifications")
  }

  function preparePanel() {
    if (panelMode === "notifications")
    NotificationService.makeReady()
    else
    ClipboardService.makeReady()
  }
}
