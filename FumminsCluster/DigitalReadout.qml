import QtQuick 2.15

Rectangle {
    id: root

    // ----- Content
    property string label: ""
    property string valueText: ""
    property string suffix: ""

    // ----- Styling (override from Main if desired)
    property color borderColor: "#d4d4d4"
    property color bgColor: "#070707"
    property color textColor: "#ffffff"
    property color accentColor: "#abd84d"

    // ----- Sizing
    property int valuePixelSize: 38
    property int labelPixelSize: 14

    width: 230
    height: 56
    radius: 6
    color: bgColor
    border.width: 2
    border.color: borderColor

    // Subtle top sheen
    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: parent.height * 0.40
        radius: root.radius
        color: "#ffffff"
        opacity: 0.06
    }

    Row {
        anchors.centerIn: parent
        spacing: 10

        Text {
            visible: root.label !== ""
            text: root.label
            color: root.textColor
            font.pixelSize: root.labelPixelSize
            font.bold: true
            opacity: 0.85
        }

        Text {
            text: root.valueText
            color: root.accentColor
            font.pixelSize: root.valuePixelSize
            font.bold: true
        }

        Text {
            visible: root.suffix !== ""
            text: root.suffix
            color: root.textColor
            font.pixelSize: root.labelPixelSize
            font.bold: true
            opacity: 0.85
        }
    }
}
