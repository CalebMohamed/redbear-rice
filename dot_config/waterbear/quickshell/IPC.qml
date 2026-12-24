import Quickshell
import Quickshell.Io

import "./Services/"
import "./Services/Providers/"

Scope {
  // this is for the wallust triggered reloads
  IpcHandler {
    target: "shell"

    function reload(): void {
      Quickshell.reload(false)
    }
  }

  // alphabetical integrations from here
  IpcHandler {
    target: "caffeine"

    function toggle(): void {
      Caffeine.toggle()
    }

    function disable(): void {
      Caffeine.disable()
    }

    function enable(): void {
      Caffeine.enable()
    }
  }

  IpcHandler {
    target: "centre"

    function toggle() {
      CentreService.toggleCentre()
    }

    function open() {
      CentreService.openCentre()
    }

    function close() {
      CentreService.closeCentre()
    }

    function clipboard(): void {
      var wasClipboard = CentreService.panelMode == "clipboard"
      CentreService.setPanel("clipboard")

      if (!CentreService.centreOpen || wasClipboard)
      CentreService.toggleCentre()
    }

    function notifications(): void {
      var wasNotifications = CentreService.panelMode == "notifications"
      CentreService.setPanel("notifications")

      if (!CentreService.centreOpen || wasNotifications)
      CentreService.toggleCentre()
    }
  }

  IpcHandler {
    target: "clock"

    function toggle() {
      Time.toggleClock()
    }

    function open() {
      Time.openClock()
    }

    function close() {
      Time.closeClock()
    }
  }

  IpcHandler {
    target: "focus"

    function toggle(): void {
      FocusMode.toggle()
    }

    function palette(): void {
      FocusMode.togglePalette()
    }
  }

  IpcHandler {
    target: "launcher"

    function toggle(): void {
      LauncherService.toggle([
        ApplicationProvider,
        CommandProvider
      ])
    }

    function wallpapers(): void {
      LauncherService.toggle([
        WallpaperProvider
      ])
    }

    function close(): void {
      LauncherService.close()
    }
  }

  IpcHandler {
    target: "osd"

    function volumeUp(): void {
      Audio.volumeUp()
      OSD.showVolume()
    }

    function volumeDown(): void {
      Audio.volumeDown()
      OSD.showVolume()
    }

    function volumeMute(): void {
      Audio.toggleMute()
      OSD.showVolume()
    }

    function brightnessUp(): void {
      Brightness.brightnessUp()
      OSD.showBrightness()
    }

    function brightnessDown(): void {
      Brightness.brightnessDown()
      OSD.showBrightness()
    }
  }

  IpcHandler {
    target: "power"

    function cycle(): void {
      PowerMode.cycle()
    }

    function saver(): void {
      PowerMode.powerSaver()
    }

    function balanced(): void {
      PowerMode.balanced()
    }

    function performance(): void {
      PowerMode.performance()
    }
  }

  IpcHandler {
    target: "wireguard"

    function toggle(): void {
      WireGuard.toggle()
    }
  }
}
