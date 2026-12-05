import QtQuick 2.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1200
    color: "#16110E"

    property bool authFailed: false
    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0

    TextConstants { id: textConstants }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.authFailed = true
            passwordInput.text = ""
            passwordInput.focus = true
        }
    }

    Image {
        anchors.fill: parent
        source: "lockscreen.png"
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    Row {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 44
        anchors.leftMargin: 48
        spacing: 8

        Repeater {
            model: [
                { label: "Shutdown", action: function() { sddm.powerOff() } },
                { label: "Restart",  action: function() { sddm.reboot() } },
                { label: "Sleep",    action: function() { sddm.suspend() } },
                {
                    label: "Heimdall",
                    action: function() {
                        if (sessionModel.rowCount() > 0) {
                            root.sessionIndex = (root.sessionIndex + 1) % sessionModel.rowCount()
                        }
                    }
                }
            ]

            delegate: Rectangle {
                width: pillText.implicitWidth + 26
                height: 28
                radius: 4
                color: pillMouse.containsMouse ? "#4E3B32" : "#E0231A16"
                border.width: 1
                border.color: "#4E3B32"

                Text {
                    id: pillText
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: modelData.label
                    color: pillMouse.containsMouse ? "#E6D8CC" : "#B3927B"
                    font.family: "JetBrains Mono"
                    font.pixelSize: 12
                    font.weight: Font.Normal
                    font.letterSpacing: 0.4
                }

                MouseArea {
                    id: pillMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: modelData.action()
                }
            }
        }
    }

    Column {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 40
        anchors.rightMargin: 48
        spacing: 4

        Text {
            id: clockText
            anchors.right: parent.right
            text: Qt.formatDateTime(new Date(), "HH:mm")
            color: "#E6D8CC"
            font.family: "JetBrains Mono"
            font.pixelSize: 64
            font.bold: true
        }

        Text {
            id: dateText
            anchors.right: parent.right
            text: Qt.formatDateTime(new Date(), "dddd, MMM dd").toUpperCase()
            color: "#9C7A63"
            font.family: "JetBrains Mono"
            font.pixelSize: 11
            font.letterSpacing: 2.5
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                var now = new Date()
                clockText.text = Qt.formatDateTime(now, "HH:mm")
                dateText.text = Qt.formatDateTime(now, "dddd, MMM dd").toUpperCase()
            }
        }
    }

    Column {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: 48
        anchors.bottomMargin: 44
        spacing: 12

        TextInput {
            id: userInput
            width: 240
            height: 20
            text: userModel.lastUser !== "" ? userModel.lastUser : "shreyas"
            color: "#E6D8CC"
            font.family: "JetBrains Mono"
            font.pixelSize: 12
            font.bold: true
            font.letterSpacing: 2.5
            font.capitalization: Font.AllUppercase
            selectByMouse: true
            KeyNavigation.tab: passwordInput
            Keys.onReturnPressed: passwordInput.focus = true
        }

        Column {
            spacing: 4

            TextInput {
                id: passwordInput
                width: 240
                height: 24
                echoMode: TextInput.Password
                passwordCharacter: "•"
                color: "#E6D8CC"
                font.family: "JetBrains Mono"
                font.pixelSize: 14
                font.letterSpacing: 3
                focus: true
                KeyNavigation.tab: userInput
                onTextChanged: root.authFailed = false
                Keys.onReturnPressed: sddm.login(userInput.text, passwordInput.text, root.sessionIndex)
            }

            Rectangle {
                width: 240
                height: 2
                color: root.authFailed ? "#B3927B" : (passwordInput.activeFocus ? "#9C7A63" : "#4E3B32")
            }
        }

        Rectangle {
            width: loginLabel.implicitWidth + 26
            height: 28
            radius: 4
            color: loginMouse.containsMouse ? "#4E3B32" : "#E0231A16"
            border.width: 1
            border.color: "#4E3B32"

            Text {
                id: loginLabel
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: root.authFailed ? "Retry" : "Log in"
                color: loginMouse.containsMouse ? "#E6D8CC" : "#B3927B"
                font.family: "JetBrains Mono"
                font.pixelSize: 12
                font.weight: Font.Normal
                font.letterSpacing: 0.4
            }

            MouseArea {
                id: loginMouse
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: sddm.login(userInput.text, passwordInput.text, root.sessionIndex)
            }
        }
    }
}
