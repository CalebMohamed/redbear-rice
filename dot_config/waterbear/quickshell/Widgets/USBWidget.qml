import QtQuick

import "../Services"
import "../Components"

StatusText {
  shown: USB.connected
  filled: true
  text: "󰕓"
}
