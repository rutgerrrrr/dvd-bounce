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
        height: width * 465.84 / 1058.4

        Image {
            id: logo
            anchors.fill: parent
            source: "dvd-logo.svg"
            // Rasterize the vector above its displayed size, including at 4K.
            sourceSize.width: 864
            sourceSize.height: 381
            smooth: true
            visible: false
        }

        ShaderEffect {
            anchors.fill: parent
            property variant source: logo
            property color tint: screen.ink
            fragmentShader: "
                varying highp vec2 qt_TexCoord0;
                uniform sampler2D source;
                uniform lowp vec4 tint;
                uniform lowp float qt_Opacity;
                void main() {
                    lowp float alpha = texture2D(source, qt_TexCoord0).a;
                    gl_FragColor = tint * alpha * qt_Opacity;
                }
            "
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
