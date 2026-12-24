import Quickshell
import QtQuick

import qs as Shell
import WallustTheme

import "../Services/"

PanelWindow {
  id: root

  enum Edge {
    Left,
    Right,
    Top,
    Bottom
  }

  enum Alignment {
    Start,
    Center,
    End
  }

  required property bool open
  property bool detached: false
  property real detachedMargin: 8

  readonly property real edgeMargin:
  detached ? detachedMargin : Shell.Style.borderSize

  signal closeRequested

  property int edge: EdgePopup.Left

  // Optional item to position the popup relative to.
  //
  // When null, the popup behaves like the original EdgePopup:
  // it is centred along the chosen screen edge.
  property Item anchorItem: null

  // Alignment along the edge.
  //
  // Left / Right:
  //   Start  = top of anchor
  //   Center = centre of anchor
  //   End    = bottom of anchor
  //
  // Top / Bottom:
  //   Start  = left of anchor
  //   Center = centre of anchor
  //   End    = right of anchor
  property int alignment: EdgePopup.Center

  // Offset along the edge.
  //
  // Left / Right: positive = down
  // Top / Bottom: positive = right
  property real offset: 0

  property real popupWidth:
  Shell.Style.iconFont.pixelSize * 6

  property real popupHeight:
  Shell.Style.iconFont.pixelSize * 6

  default property alias content: contentContainer.data

  readonly property bool horizontal:
  edge === EdgePopup.Left || edge === EdgePopup.Right

  readonly property real corner: Shell.Style.cornerRadius

  /*
   * Geometry of anchorItem relative to its containing window.
   *
   * itemRect() is not reactive. Reading windowTransform makes this
   * binding update when the containing window moves or transforms.
   */
  readonly property rect anchorRect: {
    if (!anchorItem)
    return Qt.rect(0, 0, 0, 0)

    const window = anchorItem.QsWindow.window

    if (!window)
    return Qt.rect(0, 0, 0, 0)

    window.windowTransform

    return window.itemRect(anchorItem)
  }

  /*
   * Coordinate along the screen edge at which the popup should be
   * centred.
   *
   * Only meaningful when anchorItem is set.
   */
  readonly property real anchorPosition: {
    if (!anchorItem)
    return 0

    if (horizontal) {
      switch (alignment) {
        case EdgePopup.Start:
        return anchorRect.y

        case EdgePopup.End:
        return anchorRect.y + anchorRect.height

        case EdgePopup.Center:
        default:
        return anchorRect.y + anchorRect.height / 2
      }
    }

    switch (alignment) {
      case EdgePopup.Start:
      return anchorRect.x

      case EdgePopup.End:
      return anchorRect.x + anchorRect.width

      case EdgePopup.Center:
      default:
      return anchorRect.x + anchorRect.width / 2
    }
  }

  exclusionMode: ExclusionMode.Ignore
  color: "transparent"

  /*
   * Without anchorItem:
   *   exactly the old positioning model.
   *
   * With anchorItem:
   *   add the perpendicular anchor so its margin can position it.
   */
  anchors {
    left: edge === EdgePopup.Left
    || (!horizontal && anchorItem !== null)

    right: edge === EdgePopup.Right

    top: edge === EdgePopup.Top
    || (horizontal && anchorItem !== null)

    bottom: edge === EdgePopup.Bottom
  }

  /*
   * The edge itself keeps the existing border offset.
   *
   * When anchored, the perpendicular margin positions the popup so
   * its centre coincides with anchorPosition.
   */
  margins {
    left: edge === EdgePopup.Left ? edgeMargin
    : (!horizontal && anchorItem !== null ? anchorPosition - implicitWidth / 2
    : 0)

    right: edge === EdgePopup.Right
    ? edgeMargin : 0

    top: edge === EdgePopup.Top ? edgeMargin
    : (horizontal && anchorItem !== null ? anchorPosition - implicitHeight / 2
    : 0)

    bottom: edge === EdgePopup.Bottom
    ? edgeMargin : 0
  }

  implicitWidth: horizontal || detached ? popupWidth : popupWidth + corner * 2
  implicitHeight: !horizontal || detached ? popupHeight : popupHeight + corner * 2

  mask: Region {
    item: root.open ? popupContent : null
  }

  Rectangle {
    id: popupContent

    width: root.popupWidth
    height: root.popupHeight

    anchors.verticalCenter: root.horizontal ? parent.verticalCenter : undefined
    anchors.horizontalCenter: !root.horizontal ? parent.horizontalCenter : undefined

    readonly property real pillRadius: Math.min(width, height) / 2

    topLeftRadius: root.detached ? pillRadius
    : root.edge === EdgePopup.Right || root.edge === EdgePopup.Bottom
    ? root.corner : 0

    bottomLeftRadius: root.detached ? pillRadius
    : root.edge === EdgePopup.Right || root.edge === EdgePopup.Top
    ? root.corner : 0

    topRightRadius: root.detached ? pillRadius
    : root.edge === EdgePopup.Left || root.edge === EdgePopup.Bottom
    ? root.corner : 0

    bottomRightRadius: root.detached ? pillRadius
    : root.edge === EdgePopup.Left || root.edge === EdgePopup.Top
    ? root.corner : 0

    color: Colors.background

    x: {
      switch (root.edge) {
        case EdgePopup.Left:
        return root.open ? 0 : -root.popupWidth

        case EdgePopup.Right:
        return root.open ? 0 : root.popupWidth

        default:
        return 0
      }
    }

    y: {
      switch (root.edge) {
        case EdgePopup.Top:
        return root.open ? 0 : -root.popupHeight

        case EdgePopup.Bottom:
        return root.open ? 0 : root.popupHeight

        default:
        return 0
      }
    }

    Behavior on x {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }

    Behavior on y {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }

    HoverHandler {
      onHoveredChanged: {
        if (!hovered)
        root.closeRequested()
      }
    }

    Item {
      id: contentContainer
      anchors.fill: parent
    }
  }

  // Leading bevel
  BevelCorner {
    colour: Colors.background

    anchors.top: root.horizontal ? parent.top : undefined
    anchors.left: !root.horizontal ? parent.left : undefined

    visible: !root.detached

    rotation: {
      switch (root.edge) {
        case EdgePopup.Left:   return 0
        case EdgePopup.Right:  return 270
        case EdgePopup.Top:    return 180
        case EdgePopup.Bottom: return 270
      }
    }

    // vertical doesn't matter; left put start of view by 0; right put right of view by the popupWidth - itself
    property var shownX: !root.horizontal ? 0
    : root.edge === EdgePopup.Left ? 0 
    : root.popupWidth - root.corner

    // vertical doesn't matter; left put out of view by a corner; right put out of view by the popupWidth
    property var hiddenX: !root.horizontal ? 0
    : root.edge === EdgePopup.Left ? -root.corner
    : root.popupWidth

    // horizontal doesn't matter; top put start of view by 0; bottom put bottom of view by the popupHeight - itself
    property var shownY: root.horizontal ? 0
    : root.edge === EdgePopup.Top ? 0 
    : root.popupHeight - root.corner

    // horizontal doesn't matter; top put out of view by a corner; bottom put out of view by the popupHeight
    property var hiddenY: root.horizontal ? 0
    : root.edge === EdgePopup.Top ? -root.corner
    : root.popupHeight

    x: root.open ? shownX : hiddenX
    y: root.open ? shownY : hiddenY

    Behavior on x {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }

    Behavior on y {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }
  }

  // Trailing bevel
  BevelCorner {
    colour: Colors.background

    anchors.bottom: root.horizontal ? parent.bottom : undefined
    anchors.right: !root.horizontal ? parent.right : undefined

    visible: !root.detached

    rotation: {
      switch (root.edge) {
        case EdgePopup.Left:   return 90
        case EdgePopup.Right:  return 180
        case EdgePopup.Top:    return 90
        case EdgePopup.Bottom: return 0
      }
    }

    // vertical doesn't matter; left put start of view by 0; right put right of view by the popupWidth - itself
    property var shownX: !root.horizontal ? 0
    : root.edge === EdgePopup.Left ? 0 
    : root.popupWidth - root.corner

    // vertical doesn't matter; left put out of view by a corner; right put out of view by the popupWidth
    property var hiddenX: !root.horizontal ? 0
    : root.edge === EdgePopup.Left ? -root.corner
    : root.popupWidth

    // horizontal doesn't matter; top put start of view by 0; bottom put bottom of view by the popupHeight - itself
    property var shownY: root.horizontal ? 0
    : root.edge === EdgePopup.Top ? 0 
    : root.popupHeight - root.corner

    // horizontal doesn't matter; top put out of view by a corner; bottom put out of view by the popupHeight
    property var hiddenY: root.horizontal ? 0
    : root.edge === EdgePopup.Top ? -root.corner
    : root.popupHeight

    x: root.open ? shownX : hiddenX
    y: root.open ? shownY : hiddenY

    Behavior on x {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }

    Behavior on y {
      enabled: !root.detached && !FocusMode.transitioning
      NumberAnimation {
        duration: 200
        easing.type: Easing.OutCubic
      }
    }
  }
}
