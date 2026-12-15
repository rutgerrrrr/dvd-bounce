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
    property real startX: Math.random() * rightEdge
    property real startY: Math.random() * bottomEdge
    readonly property real firstX: velocityX > 0 ? rightEdge : 0
    readonly property real firstY: velocityY > 0 ? bottomEdge : 0

    readonly property real rightEdge: width - mark.width
    readonly property real bottomEdge: height - mark.height

    Item {
        id: mark

        x: screen.startX
        y: screen.startY
        width: 302.4
        height: width * 465.84 / 1058.4

        DvdLogo {
            anchors.fill: parent
            fillColor: Qt.hsla(screen.hue, 0.78, 0.52, 1)
            opacity: 0.35 + 0.65 * screen.level
        }
    }

    function changeColor() {
        hue = (hue + 0.27 + Math.random() * 0.28) % 1;
    }

    SequentialAnimation {
        running: screen.visible

        XAnimator {
            target: mark
            from: screen.startX
            to: screen.firstX
            duration: Math.max(1, Math.round(Math.abs(screen.firstX - screen.startX) / Math.abs(screen.velocityX) * 1000))
            easing.type: Easing.Linear
        }
        ScriptAction { script: screen.changeColor() }

        SequentialAnimation {
            loops: Animation.Infinite

            XAnimator {
                target: mark
                from: screen.firstX
                to: screen.rightEdge - screen.firstX
                duration: Math.round(screen.rightEdge / Math.abs(screen.velocityX) * 1000)
                easing.type: Easing.Linear
            }
            ScriptAction { script: screen.changeColor() }

            XAnimator {
                target: mark
                from: screen.rightEdge - screen.firstX
                to: screen.firstX
                duration: Math.round(screen.rightEdge / Math.abs(screen.velocityX) * 1000)
                easing.type: Easing.Linear
            }
            ScriptAction { script: screen.changeColor() }
        }
    }

    SequentialAnimation {
        running: screen.visible

        YAnimator {
            target: mark
            from: screen.startY
            to: screen.firstY
            duration: Math.max(1, Math.round(Math.abs(screen.firstY - screen.startY) / Math.abs(screen.velocityY) * 1000))
            easing.type: Easing.Linear
        }
        ScriptAction { script: screen.changeColor() }

        SequentialAnimation {
            loops: Animation.Infinite

            YAnimator {
                target: mark
                from: screen.firstY
                to: screen.bottomEdge - screen.firstY
                duration: Math.round(screen.bottomEdge / Math.abs(screen.velocityY) * 1000)
                easing.type: Easing.Linear
            }
            ScriptAction { script: screen.changeColor() }

            YAnimator {
                target: mark
                from: screen.bottomEdge - screen.firstY
                to: screen.firstY
                duration: Math.round(screen.bottomEdge / Math.abs(screen.velocityY) * 1000)
                easing.type: Easing.Linear
            }
            ScriptAction { script: screen.changeColor() }
        }
    }
}
