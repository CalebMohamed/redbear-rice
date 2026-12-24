pragma Singleton

import Quickshell
import Quickshell.Hyprland

Singleton {
  id: root
  // this service is the authorative location of whether the Centre is open so
  // that the widget can hook into it without having to be connected directly
  // to it
  property bool centreOpen: false

  property string panelMode: "notifications"

  // the service also determines what screen the centre should open on
  property var centreScreen: null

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
