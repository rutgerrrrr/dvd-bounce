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
    property real velocityX: (Math.random() < 0.5 ? -1 : 1) * 148.2
    property real velocityY: (Math.random() < 0.5 ? -1 : 1) * 107.9

    Component.onCompleted: {
        mark.x = Math.random() * rightEdge;
        mark.y = Math.random() * bottomEdge;
    }

    readonly property real rightEdge: width - mark.width
    readonly property real bottomEdge: height - mark.height

    Item {
        id: mark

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


    // Fixed increments follow Toasters' approach. A delayed tick never
    // produces an extra-large catch-up step.
    Timer {
        interval: 16
        repeat: true
        running: screen.visible

        onTriggered: {
            var dt = 0.016;
            var nextX = mark.x + screen.velocityX * dt;
            var nextY = mark.y + screen.velocityY * dt;
            var hitX = nextX < 0 || nextX > screen.rightEdge;
            var hitY = nextY < 0 || nextY > screen.bottomEdge;

            if (hitX) {
                nextX = nextX < 0 ? -nextX : 2 * screen.rightEdge - nextX;
                screen.velocityX = -screen.velocityX;
            }
            if (hitY) {
                nextY = nextY < 0 ? -nextY : 2 * screen.bottomEdge - nextY;
                screen.velocityY = -screen.velocityY;
            }

            mark.x = nextX;
            mark.y = nextY;
            if (hitX || hitY)
                screen.changeColor();
        }
    }
}
