import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Custom Buttons")

    ListModel {
        id: buttonModel

        ListElement { label: "Button 1"; btn1Color: "red"    }
        ListElement { label: "Button 2"; btn1Color: "blue"   }
        ListElement { label: "Button 3"; btn1Color: "green"  }
        ListElement { label: "Button 4"; btn1Color: "orange" }
        ListElement { label: "Button 5"; btn1Color: "purple" }
    }

    ListView {
        anchors.centerIn: parent
        width: 300
        height: 400
        spacing: 10
        model: buttonModel

        delegate: Rectangle {
            width: 250
            height: 55
            radius: 8
            color: btn1Color

            Text {
                anchors.centerIn: parent
                text: label
                color: "white"
                font.pixelSize: 18
                font.bold: true
            }

            MouseArea {
                anchors.fill: parent
                onClicked: statusText.text = label + " clicked!"
            }
        }
    }

    Text {
        id: statusText
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
        text: "Click any button..."
        font.pixelSize: 16
        color: "black"
    }
}
