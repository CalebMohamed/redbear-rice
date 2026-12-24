pragma Singleton

import Quickshell

LauncherProvider {
  name: "applications"
  placeholder: "search applications..."

  items: DesktopEntries.applications.values.map(app => ({
    name: app.name,
    entry: app
  }))

  onExecute: item => item.entry.execute()
}
