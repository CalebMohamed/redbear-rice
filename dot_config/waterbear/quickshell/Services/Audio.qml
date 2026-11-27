pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

Singleton {
  id: root

  readonly property PwNode sink: Pipewire.defaultAudioSink

  readonly property bool available:
    sink !== null && sink.audio !== null && sink.ready
  readonly property real volume: available ? sink.audio.volume : 0
  readonly property bool muted: available ? sink.audio.muted : false
  readonly property int percentage: Math.round(volume * 100)

  // Raw peripheral data for presentation widgets.
  // Each entry: { name, type, selected }
  property var outputDevices: []
  readonly property bool hasPeripheral: outputDevices.length > 0

  PwObjectTracker {
    objects: root.sink ? [root.sink] : []
  }

  function refreshDevices(): void {
    if (!deviceQuery.running)
      deviceQuery.running = true
  }

  Process {
    id: deviceQuery
    command: ["pactl", "-f", "json", "list", "sinks"]

    stdout: StdioCollector {
      onStreamFinished: {
        try {
          const sinks = JSON.parse(text)
          const devices = []

          for (const output of sinks) {
            const props = output.properties || {}
            const name = output.name || ""
            const description = output.description || name
            const bus = String(props["device.bus"] || "").toLowerCase()
            const api = String(props["device.api"] || "").toLowerCase()

            const bluetooth = bus === "bluetooth"
              || api === "bluez5"
              || name.startsWith("bluez_output.")

            const port = output.active_port
            const portName = typeof port === "string"
              ? port
              : (port?.name || "")

            const headphones = /headphone|headset/i.test(portName)

            if (!bluetooth && !headphones)
              continue

            devices.push({
              name: description,
              type: bluetooth ? "bluetooth" : "headphones",
              selected: root.sink !== null
                && root.sink.name === name
            })
          }

          root.outputDevices = devices
        } catch (error) {
          console.warn("Audio device query failed:", error)
        }
      }
    }
  }

  // Refresh when the default sink changes.
  onSinkChanged: refreshDevices()

  // Also detect physical jack changes and new Bluetooth sinks.
  Timer {
    interval: 2000
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: root.refreshDevices()
  }

  function setVolume(value: real): void {
    if (!available)
      return

    sink.audio.volume = Math.max(0, Math.min(1, value))
  }

  function changeVolume(delta: real): void {
    setVolume(volume + delta)
  }

  function volumeUp(): void {
    changeVolume(0.05)
  }

  function volumeDown(): void {
    changeVolume(-0.05)
  }

  function toggleMute(): void {
    if (!available)
      return

    sink.audio.muted = !sink.audio.muted
  }

  function setMuted(value: bool): void {
    if (!available)
      return

    sink.audio.muted = value
  }
}
