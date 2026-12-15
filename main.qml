import QtQuick 2.4
import Eos.Window 0.1

WebOSWindow {
    id: screen

    width: 1920
    height: 1080
    windowType: "_WEBOS_WINDOW_TYPE_SCREENSAVER"
    appId: "com.webos.app.screensaver"
    title: "DVD Bounce"
    visible: true
    color: "black"

    property real level: __TVWEB_LEVEL__
    property real hue: Math.random()
    readonly property real startPhaseX: Math.random() * 2
    readonly property real startPhaseY: Math.random() * 2
    property real phaseX: startPhaseX
    property real phaseY: startPhaseY
    readonly property bool movingRight: phaseX % 2 < 1
    readonly property bool movingDown: phaseY % 2 < 1

    onMovingRightChanged: changeColor()
    onMovingDownChanged: changeColor()

    readonly property real rightEdge: width - mark.width
    readonly property real bottomEdge: height - mark.height

    Item {
        id: mark

        x: screen.rightEdge * (1 - Math.abs(screen.phaseX % 2 - 1))
        y: screen.bottomEdge * (1 - Math.abs(screen.phaseY % 2 - 1))
        width: 302.4
        height: width * 465.84 / 1058.4

        ShaderEffectSource {
            id: logoCache
            anchors.fill: parent
            sourceItem: logoArtwork
            hideSource: true
            live: false
            smooth: true
            textureSize: Qt.size(Math.ceil(width * 2), Math.ceil(height * 2))
            opacity: 0.35 + 0.65 * screen.level

            Component.onCompleted: scheduleUpdate()
        }
    }

    // The vector artwork stays outside the moving item. Rebuild the cached
    // texture only when the fill changes, then move the cached texture.
    DvdLogo {
        id: logoArtwork
        width: mark.width
        height: mark.height
        fillColor: Qt.hsla(screen.hue, 0.78, 0.52, 1)
        onFillColorChanged: logoCache.scheduleUpdate()
    }

    function changeColor() {
        hue = (hue + 0.27 + Math.random() * 0.28) % 1;
    }


    NumberAnimation {
        target: screen
        property: "phaseX"
        from: screen.startPhaseX
        to: screen.startPhaseX + 2
        duration: Math.round(2 * screen.rightEdge / 148.2 * 1000)
        easing.type: Easing.Linear
        loops: Animation.Infinite
        running: screen.visible
    }

    NumberAnimation {
        target: screen
        property: "phaseY"
        from: screen.startPhaseY
        to: screen.startPhaseY + 2
        duration: Math.round(2 * screen.bottomEdge / 107.9 * 1000)
        easing.type: Easing.Linear
        loops: Animation.Infinite
        running: screen.visible
    }
}
