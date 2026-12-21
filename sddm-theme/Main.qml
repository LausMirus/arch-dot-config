import QtQuick 2.15
import QtQuick.Controls 2.15

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#101116"

    // login fn()
    function startLogin() {
        if (passwordField.text.length > 0) {
            errorText.text = ""

            sddm.login(
                userModel.lastUser,
                passwordField.text,
                sessionSelector.currentIndex
            )
        }
    }

    // BG-custom
    Image {
        id: wallpaper
        anchors.fill: parent
        source: Qt.resolvedUrl("arch_logo_wallpaper.png")
        fillMode: Image.PreserveAspectCrop
        asynchronous: false
    }

    // overlay
    Rectangle {
        anchors.fill: parent
        color: "#55000000"
    }

    // center everything
    Column {
        anchors.centerIn: parent
        width: 230
        spacing: 18

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "are you the root ?!"
            color: "white"
            font.pixelSize: 20
            font.weight: Font.Light
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: userModel.lastUser
            color: "#aaaaaa"
            font.pixelSize: 14
        }

        // passkey and unlock btn
        Row {
            width: parent.width
            spacing: 8

            TextField {
                id: passwordField
                width: 200
                height: 30

                placeholderText: "Password"
                echoMode: TextInput.Password
                color: "white"
                placeholderTextColor: "#999999"
                font.pixelSize: 12
                focus: true

                background: Rectangle {
                    color: "#99000000"
                    radius: 0
                    border.color: passwordField.activeFocus
                                  ? "#aaaaaa" : "#55ffffff"
                }

                onAccepted: root.startLogin()
            }

            Button {
                width: 50
                height: 30
                text: "→"

                onClicked: root.startLogin()

                background: Rectangle {
                    radius: 8
                    color: parent.down ? "#cccccc" : "#eeeeee"
                }

                contentItem: Text {
                    text: parent.text
                    color: "#111111"
                    font.pixelSize: 22
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }

        // login error
        Text {
            id: errorText
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#ff7777"
            font.pixelSize: 12
        }
    }

    // session handler
    ComboBox {
        id: sessionSelector

        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.leftMargin: 35
        anchors.bottomMargin: 30

        width: 140
        height: 30

        model: sessionModel
        textRole: "name"
        currentIndex: sessionModel.lastIndex

        background: Rectangle {
            color: "#99000000"
            radius: 0
            border.color: "#55ffffff"
        }

        contentItem: Text {
            leftPadding: 12
            text: sessionSelector.displayText
            color: "white"
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
        }

        indicator: Text {
            text: "⌄"
            color: "white"
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 18
        }
    }

    // power-menu
    ComboBox {
        id: powerSelector

        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 35
        anchors.bottomMargin: 30

        width: 140
        height: 30

        model: ["power-menu","Power off", "Reboot"]
        currentIndex: 0

        onActivated: function(index) {
            if (index === 1 && sddm.canPowerOff) {
                sddm.powerOff()
            }

            if (index === 2 && sddm.canReboot) {
                sddm.reboot()
            }

            currentIndex = 0
        }

        background: Rectangle {
            color: "#99000000"
            radius: 0
            border.color: "#55ffffff"
        }

        contentItem: Text {
            leftPadding: 12
            text: powerSelector.displayText
            color: "white"
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
        }

        indicator: Text {
            text: "⌄"
            color: "white"
            anchors.right: parent.right
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 18
        }
    }

    // login fail handler
    Connections {
        target: sddm

        function onLoginFailed() {
            errorText.text = "Incorrect password"
            passwordField.clear()
            passwordField.forceActiveFocus()
        }
    }

    Component.onCompleted: {
        passwordField.forceActiveFocus()
    }
}
