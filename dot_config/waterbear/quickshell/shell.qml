import QtQuick
import QtQml

import Quickshell
import Quickshell.Io
import Quickshell.Networking

import "./Components/"
import "./Services/"
import "./Modules/Frame/"
import "./Modules/MinimalShell/"

import "./Modules/Centre/"
import "./Modules/Launcher/"
import "./Modules/OSD/"

Scope {
  // IPC handlers for hyprland integration mainly
  IPC {}

  // inhibits the reload popup (since I have it reload on every background change)
  Connections {
    target: Quickshell

    function onReloadCompleted(): void {
      Quickshell.inhibitReloadPopup()
    }
  }

  Centre {
    screen: CentreService.screen
  }

  Clock {
    screen: Time.screen
  }

  Launcher {
    screen: LauncherService.screen
  }

  Variants {
    model: Quickshell.screens

    Scope {
      id: screenScope

      required property var modelData

      LazyLoader {
        active: !FocusMode.enabled

        Scope {
          Frame {
            screen: screenScope.modelData
          }

          FrameWidgets {
            screen: screenScope.modelData
          }
        }
      }

      LazyLoader {
        active: FocusMode.enabled

        MinimalShell {
          screen: screenScope.modelData
          showPalette: FocusMode.showPalette
        }
      }

      MediaOSD {
        screen: screenScope.modelData
      }
    }
  }
}
