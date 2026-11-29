import QtQuick

import "../Services"
import "../Components"

StatusText {
  shown: Audio.microphoneActive
  filled: true
  text: "󰍬"
}
