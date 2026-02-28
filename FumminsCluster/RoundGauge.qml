import QtQuick 2.15

Item {
    id: root

    // -------------------------
    // Core geometry
    // -------------------------
    width: 380
    height: 380

    // -------------------------
    // Value / dial config
    // -------------------------
    property real value: 0
    property real minValue: 0
    property real maxValue: 100
    // Match classic cluster sweep by default (about 240°).
    // Individual gauges (e.g. half-gauges) can override these.
    property real startAngle: -120
    property real endAngle: 120

    // Tick configuration
    property int majorTicks: 7
    property int minorTicksPerMajor: 4
    property real numberEvery: 20

    // Value-based tick styling (optional)
    property bool useValueTicks: false
    property real tickStep: 1
    property real mediumTickLen: 0
    property real mediumTickWidth: 0

    // Labels
    property string units: ""
    property bool showNumbers: true
    property bool thousandsLabels: false
    property bool hideZeroLabel: false
    property bool showUnitsText: true

    // Redline
    property real redlineFrom: 0
    property real redlineTo: 0
    property bool showRedline: false

    // Needle
    property url needleSource: ""
    property real pivotX: 0
    property real pivotY: 0
    property real needleScale: 1.0
    property bool needleSmooth: true

    // Flashing alerts
    property bool alert: false
    property color alertColor: "#ff2a2a"
    property int alertFlashMs: 450
    property real alertRingWidth: 7

    // Styling
    // Provide a style object with keys to override defaults.
    // Example keys:
    //  - pivotX, pivotY, needleScale, needleSource
    //  - tickColor, minorTickColor
    //  - showRings, outerRingColor, innerRingColor
    //  - numberColor, unitsColor
    property var style: ({})

    function styleValue(name, fallback) {
        if (style && style[name] !== undefined)
            return style[name]
        return fallback
    }

    // Anything placed inside RoundGauge { ... } will be drawn UNDER the needle.
    default property alias underNeedleChildren: underNeedleLayer.data

    // -------------------------
    // Face
    // -------------------------
    GaugeFace {
        id: face
        anchors.fill: parent

        minValue: root.minValue
        maxValue: root.maxValue

        majorTicks: root.majorTicks
        minorTicksPerMajor: root.minorTicksPerMajor

        startAngle: root.startAngle
        endAngle: root.endAngle

        // Hide built-in units text for compact/half gauges by feeding empty string.
        units: root.showUnitsText ? root.units : ""
        numberEvery: root.numberEvery

        showNumbers: root.showNumbers
        thousandsLabels: root.thousandsLabels
        hideZeroLabel: root.hideZeroLabel

        showRedline: root.showRedline
        redlineFrom: root.redlineFrom
        redlineTo: root.redlineTo

        useValueTicks: root.useValueTicks
        tickStep: root.tickStep
        mediumTickLen: (root.mediumTickLen > 0 ? root.mediumTickLen : radius * 0.12)
        mediumTickWidth: (root.mediumTickWidth > 0 ? root.mediumTickWidth : 3)

        tickColor: root.styleValue("tickColor", "white")
        minorTickColor: root.styleValue("minorTickColor", "#bdbdbd")
        numberColor: root.styleValue("numberColor", "white")

        showRings: root.styleValue("showRings", true)
        outerRingColor: root.styleValue("outerRingColor", "#2a2a2a")
        innerRingColor: root.styleValue("innerRingColor", "#111111")

        z: 0
    }

    // Under-needle layer (MPH plate / trip plate / icons that should sit above ticks but below needle)
    Item {
        id: underNeedleLayer
        anchors.fill: parent
        z: 5
    }

    // -------------------------
    // Needle
    // -------------------------
    GaugeNeedle {
        id: needle
        anchors.fill: parent

        source: root.styleValue("needleSource", root.needleSource)
        pivotX: root.styleValue("pivotX", root.pivotX)
        pivotY: root.styleValue("pivotY", root.pivotY)
        needleScale: root.styleValue("needleScale", root.needleScale)

        value: root.value
        minValue: root.minValue
        maxValue: root.maxValue
        minAngle: root.startAngle
        maxAngle: root.endAngle

        smoothEnabled: root.needleSmooth
        z: 10
    }

    // -------------------------
    // Alert ring (flashing)
    // -------------------------
    Canvas {
        id: alertRing
        anchors.fill: parent
        visible: root.alert
        opacity: root.alert ? 1.0 : 0.0
        z: 20

        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()
            ctx.clearRect(0, 0, width, height)

            var cx = width / 2
            var cy = height / 2
            var r = Math.min(width, height) * 0.485

            ctx.beginPath()
            ctx.strokeStyle = root.alertColor
            ctx.lineWidth = root.alertRingWidth
            ctx.lineCap = "round"
            ctx.arc(cx, cy, r, 0, Math.PI * 2, false)
            ctx.stroke()
        }

        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        Component.onCompleted: requestPaint()
    }

    SequentialAnimation {
        id: alertFlash
        running: root.alert
        loops: Animation.Infinite

        NumberAnimation { target: alertRing; property: "opacity"; to: 1.0; duration: root.alertFlashMs * 0.55; easing.type: Easing.InOutQuad }
        NumberAnimation { target: alertRing; property: "opacity"; to: 0.15; duration: root.alertFlashMs * 0.45; easing.type: Easing.InOutQuad }
    }
}
