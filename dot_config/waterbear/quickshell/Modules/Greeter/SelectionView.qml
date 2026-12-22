import QtQuick
import WallustTheme
import qs as Shell

FocusScope {
  id: root

  required property GreeterContext context

  implicitWidth: optionsColumn.implicitWidth
  implicitHeight: optionsColumn.implicitHeight

  focus: true

  Column {
    id: optionsColumn
    spacing: 8

    Text {
      text: root.context.selectionMode === GreeterContext.User
        ? "Select user"
        : "Select session"

      font: Shell.Style.uiFont
      color: Colors.textMuted
    }

    Repeater {
      model: root.context.options

      Text {
        required property int index
        required property string modelData

        readonly property bool selected:
          index === root.context.selectionIndex

        text: (selected ? "› " : "  ") + modelData
        font: Shell.Style.passwordFont
        color: selected ? Colors.accent : Colors.textMuted
      }
    }
  }

  Keys.onPressed: event => {
    switch (event.key) {
      case Qt.Key_Up:
      case Qt.Key_K:
        context.cycle(-1)
        break

      case Qt.Key_Down:
      case Qt.Key_J:
        context.cycle(1)
        break

      case Qt.Key_Return:
      case Qt.Key_Enter:
        context.confirmSelection()
        break

      case Qt.Key_Escape:
        context.cancelSelection()
        break

      default:
        return
    }

    event.accepted = true
  }
}
