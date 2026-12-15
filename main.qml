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
    property real velocityX: (Math.random() < 0.5 ? -1 : 1) * 114
    property real velocityY: (Math.random() < 0.5 ? -1 : 1) * 83
    property double lastFrame: 0

    readonly property real rightEdge: width - mark.width
    readonly property real bottomEdge: height - mark.height
    readonly property color ink: Qt.hsla(hue, 0.78, 0.18 + 0.34 * level, 1)

    Component.onCompleted: {
        mark.x = Math.random() * rightEdge;
        mark.y = Math.random() * bottomEdge;
        lastFrame = Date.now();
    }

    Item {
        id: mark

        width: 216
        height: 100

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            y: 1
            text: "DVD"
            color: screen.ink
            font.pixelSize: 64
            font.bold: true
            font.italic: true
        }

        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            y: 70
            width: 184
            height: 28
            radius: height / 2
            color: screen.ink

            Rectangle {
                anchors.centerIn: parent
                width: 38
                height: 7
                radius: height / 2
                color: "black"
            }
        }
    }

    Timer {
        interval: 33
        running: screen.visible
        repeat: true

        onTriggered: {
            var now = Date.now();
            var seconds = Math.max(0, Math.min(0.1, (now - screen.lastFrame) / 1000));
            screen.lastFrame = now;

            var nextX = mark.x + screen.velocityX * seconds;
            var nextY = mark.y + screen.velocityY * seconds;
            var hitLeft = nextX < 0;
            var hitRight = nextX > screen.rightEdge;
            var hitTop = nextY < 0;
            var hitBottom = nextY > screen.bottomEdge;

            // Reflect the overshoot to keep the motion continuous at each wall.
            if (hitLeft || hitRight) {
                nextX = hitLeft ? -nextX : 2 * screen.rightEdge - nextX;
                screen.velocityX = -screen.velocityX;
            }
            if (hitTop || hitBottom) {
                nextY = hitTop ? -nextY : 2 * screen.bottomEdge - nextY;
                screen.velocityY = -screen.velocityY;
            }
            if (hitLeft || hitRight || hitTop || hitBottom) {
                screen.hue = (screen.hue + 0.27 + Math.random() * 0.28) % 1;
            }

            mark.x = nextX;
            mark.y = nextY;
        }
    }
}
