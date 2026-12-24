import QtQuick

QtObject {
  required property string name
  required property string placeholder

  property var items: []

  signal prepare()
  signal execute(var item)
}
