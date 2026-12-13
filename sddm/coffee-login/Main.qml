import QtQuick 2.15
import QtQuick.Effects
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
            passwordInput.forceActiveFocus()
        }
    }

    Connections {
        target: sessionModel
        function onRowsInserted() {
            if (sessionModel.lastIndex >= 0) root.sessionIndex = sessionModel.lastIndex
        }
        function onModelReset() {
            if (sessionModel.lastIndex >= 0) root.sessionIndex = sessionModel.lastIndex
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: passwordInput.forceActiveFocus()
    }

    Item {
        id: contentLayer
        anchors.fill: parent
        opacity: 0

        Component.onCompleted: {
            opacity = 1
            if (sessionModel.lastIndex >= 0) root.sessionIndex = sessionModel.lastIndex
            passwordInput.forceActiveFocus()
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 220
                easing.type: Easing.OutCubic
            }
        }

        Image {
            id: bgWallpaper
            anchors.fill: parent
            source: "background.png"
            fillMode: Image.PreserveAspectCrop
            smooth: true
            visible: false
        }

        MultiEffect {
            anchors.fill: bgWallpaper
            source: bgWallpaper
            blurEnabled: true
            blurMax: 32
            blur: 0.65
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
                    height: 30
                    radius: 4
                    color: pillMouse.containsMouse ? "#4E3B32" : "#EB231A16"
                    border.width: 1
                    border.color: pillMouse.containsMouse ? "#B3927B" : "#9C7A63"

                    Behavior on color {
                        ColorAnimation { duration: 140; easing.type: Easing.OutCubic }
                    }
                    Behavior on border.color {
                        ColorAnimation { duration: 140; easing.type: Easing.OutCubic }
                    }

                    Text {
                        id: pillText
                        anchors.fill: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        text: modelData.label
                        color: "#E6D8CC"
                        font.family: "JetBrainsMono Nerd Font"
                        font.pixelSize: 12
                        font.weight: Font.Medium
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
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 64
                font.bold: true
            }

            Text {
                id: dateText
                anchors.right: parent.right
                text: Qt.formatDateTime(new Date(), "dddd, MMM dd").toUpperCase()
                color: "#9C7A63"
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 14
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
                width: 260
                height: 22
                text: userModel.lastUser !== "" ? userModel.lastUser : "shreyas"
                color: "#E6D8CC"
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 12
                font.bold: true
                font.letterSpacing: 2.5
                font.capitalization: Font.AllUppercase
                selectByMouse: true
                KeyNavigation.tab: passwordInput
                Keys.onReturnPressed: passwordInput.forceActiveFocus()

                cursorDelegate: Rectangle {
                    width: 2.2
                    height: 16
                    radius: 1
                    color: "#B3927B"
                }
            }

            Column {
                spacing: 6

                TextInput {
                    id: passwordInput
                    width: 260
                    height: 30
                    echoMode: TextInput.Password
                    passwordCharacter: "•"
                    color: "#E6D8CC"
                    font.family: "JetBrainsMono Nerd Font"
                    font.pixelSize: 16
                    font.letterSpacing: 3
                    focus: true
                    KeyNavigation.tab: userInput
                    onTextChanged: root.authFailed = false
                    Keys.onReturnPressed: sddm.login(userInput.text, passwordInput.text, root.sessionIndex)

                    cursorDelegate: Rectangle {
                        width: 2.6
                        height: 20
                        radius: 1
                        color: "#B3927B"
                    }
                }

                Rectangle {
                    width: 260
                    height: 2
                    color: root.authFailed ? "#B3927B" : (passwordInput.activeFocus ? "#9C7A63" : "#4E3B32")

                    Behavior on color {
                        ColorAnimation { duration: 140; easing.type: Easing.OutCubic }
                    }
                }
            }

            Rectangle {
                width: loginLabel.implicitWidth + 26
                height: 30
                radius: 4
                color: loginMouse.containsMouse ? "#4E3B32" : "#EB231A16"
                border.width: 1
                border.color: loginMouse.containsMouse ? "#B3927B" : "#9C7A63"

                Behavior on color {
                    ColorAnimation { duration: 140; easing.type: Easing.OutCubic }
                }
                Behavior on border.color {
                    ColorAnimation { duration: 140; easing.type: Easing.OutCubic }
                }

                Text {
                    id: loginLabel
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: root.authFailed ? "Retry" : "Log in"
                    color: "#E6D8CC"
                    font.family: "JetBrainsMono Nerd Font"
                    font.pixelSize: 12
                    font.weight: Font.Medium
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
}
