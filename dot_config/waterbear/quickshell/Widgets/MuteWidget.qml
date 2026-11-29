import QtQuick

import "../Services"
import "../Components"

StatusText {
  shown: Audio.available && Audio.muted
  filled: true
  text: "󰝟"
}
