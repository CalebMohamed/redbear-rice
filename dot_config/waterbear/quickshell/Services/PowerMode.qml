pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.UPower

Singleton {
  id: root

  readonly property int profile: PowerProfiles.profile

  readonly property bool hasPerformance:
    PowerProfiles.hasPerformanceProfile

  function setProfile(value: int): void {
    if (value === PowerProfile.Performance && !hasPerformance)
      return

    PowerProfiles.profile = value
  }

  function cycle(): void {
    if (profile === PowerProfile.PowerSaver) {
      setProfile(PowerProfile.Balanced)
    } else if (profile === PowerProfile.Balanced) {
      setProfile(hasPerformance
        ? PowerProfile.Performance
        : PowerProfile.PowerSaver)
    } else {
      setProfile(PowerProfile.PowerSaver)
    }
  }

  function powerSaver(): void {
    setProfile(PowerProfile.PowerSaver)
  }

  function balanced(): void {
    setProfile(PowerProfile.Balanced)
  }

  function performance(): void {
    setProfile(PowerProfile.Performance)
  }
}
