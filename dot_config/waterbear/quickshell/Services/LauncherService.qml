pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
  id: root

  property bool launcherOpen: false
  property var screen: null

  property var providers: []
  property int providerIndex: 0

  readonly property var provider:
  providers[providerIndex] ?? null

  readonly property bool canSwitchProvider:
  providers.length > 1

  property string query: ""
  property int selectedIndex: 0

  // Filtering ---------------------------------------------------------

  readonly property var results: {
    const source = provider?.items ?? []
    const q = query.trim().toLowerCase()

    return source
    .map(item => ({
      item: item,
      score: matchScore(item.name.toLowerCase(), q)
    }))
    .filter(result => result.score >= 0)
    .sort((a, b) =>
    b.score - a.score ||
    a.item.name.localeCompare(b.item.name))
    .map(result => result.item)
  }

  onResultsChanged: selectedIndex = 0

  function matchScore(name, query) {
    if (name === query) return 3
    if (name.startsWith(query)) return 2
    if (name.includes(query)) return 1
    return -1
  }

  // Session management ------------------------------------------------

  function open(newProviders) {
    if (newProviders.length === 0)
    return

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

    providers = newProviders
    providerIndex = 0
    selectedIndex = 0
    query = ""

    provider.prepare()
    launcherOpen = true
  }

  function close() {
    launcherOpen = false
  }

  function toggle(newProviders) {
    if (launcherOpen)
    close()
    else
    open(newProviders)
  }

  // Navigation --------------------------------------------------------

  function nextProvider() {
    if (!canSwitchProvider)
    return

    providerIndex = (providerIndex + 1) % providers.length
    selectedIndex = 0

    provider.prepare()
  }

  function moveSelection(delta) {
    const n = results.length

    if (n > 0)
    selectedIndex = (selectedIndex + delta + n) % n
  }

  function launchSelected() {
    const item = results[selectedIndex]
    const activeProvider = provider

    if (!item || !activeProvider)
    return

    close()
    activeProvider.execute(item)
  }
}
