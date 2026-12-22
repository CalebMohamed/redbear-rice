import QtQuick
import QtQml

import Quickshell
import Quickshell.Io
import Quickshell.Networking

import "./Components/"
import "./Services/"
import "./Modules/Frame/"
import "./Modules/OSD/"
import "./Modules/Centre/"

Scope {
  // this is for the wallust triggered reloads
  IpcHandler {
    target: "shell"

    function reload(): void {
      Quickshell.reload(false)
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

  // inhibits the reload popup (since I have it reload on every background change)
  Connections {
    target: Quickshell

    function onReloadCompleted(): void {
      Quickshell.inhibitReloadPopup()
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
  }

  Centre {
    screen: CentreService.centreScreen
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

  Clock {
    screen: Time.clockScreen
  }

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

  Variants {
    model: Quickshell.screens

    Scope {
      required property var modelData

      Frame {
        screen: modelData
      }

      FrameWidgets {
        screen: modelData
      }

      MediaOSD {
        screen: modelData
      }
    }
  }
}
