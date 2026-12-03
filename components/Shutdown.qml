import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import QtQuick.Effects

import ".."

Item {
    property bool clicked: false
    readonly property int hoveredBtnSize: 180
    readonly property int regularBtnSize: 140

    id: root
    implicitHeight: text.implicitHeight
    implicitWidth: text.implicitWidth

    function triggerAction(cmd) {
        root.clicked = false
        Quickshell.execDetached(cmd)
    }

    onClickedChanged: {
        if (root.clicked) {
            overlayContent.forceActiveFocus()
        }
    }

    Text {
        id: text

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: root.clicked = !root.clicked
        }

        PanelWindow {
            id: powerPopup
            visible: root.clicked
            color: "#88121212"

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.clicked = false
            }

            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

            BackgroundEffect.blurRegion: Region {
                item: powerPopup.contentItem
            }

            Item {
                id: overlayContent
                anchors.fill: parent
                focus: true

                Keys.onEscapePressed: event => {
                    root.clicked = false
                    event.accepted = true
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: root.clicked = false
                }

                RowLayout {
                    anchors.centerIn: parent
                    spacing: 12

                    Rectangle {
                        id: shutdownBtn
                        implicitHeight: shutdownArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        implicitWidth: shutdownArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        radius: 18
                        color: shutdownArea.containsMouse ? Global.hoverColor : Global.backgroundColor

                        Behavior on implicitWidth { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                        Behavior on implicitHeight { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: "#80000000"
                            shadowBlur: 0.6
                            shadowVerticalOffset: 8
                        }

                        MouseArea {
                            id: shutdownArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.triggerAction(["systemctl", "poweroff"])
                        }

                        ColumnLayout {
                            anchors.centerIn: parent
                            spacing: 8

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: "⏻"
                                color: shutdownArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 32
                            }

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: "Shutdown"
                                color: shutdownArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 16
                            }
                        }
                    }

                    Rectangle {
                        id: rebootBtn
                        implicitHeight: rebootArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        implicitWidth: rebootArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        radius: 18
                        color: rebootArea.containsMouse ? Global.hoverColor : Global.backgroundColor

                        Behavior on implicitWidth { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                        Behavior on implicitHeight { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: "#80000000"
                            shadowBlur: 0.6
                            shadowVerticalOffset: 8
                        }

                        MouseArea {
                            id: rebootArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.triggerAction(["systemctl", "reboot"])
                        }

                        ColumnLayout {
                            anchors.centerIn: parent
                            spacing: 8

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: ""
                                color: rebootArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 32
                            }

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: "Reboot"
                                color: rebootArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 16
                            }
                        }
                    }

                    Rectangle {
                        id: lockBtn
                        implicitHeight: lockArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        implicitWidth: lockArea.containsMouse ? root.hoveredBtnSize : root.regularBtnSize
                        radius: 18
                        color: lockArea.containsMouse ? Global.hoverColor : Global.backgroundColor

                        Behavior on implicitWidth { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                        Behavior on implicitHeight { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: "#80000000"
                            shadowBlur: 0.6
                            shadowVerticalOffset: 8
                        }

                        MouseArea {
                            id: lockArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: root.triggerAction(["hyprlock"])
                        }

                        ColumnLayout {
                            anchors.centerIn: parent
                            spacing: 8

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: ""
                                color: lockArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 32
                            }

                            Text {
                                Layout.alignment: Qt.AlignHCenter
                                text: "Lock"
                                color: lockArea.containsMouse ? Global.backgroundColor : Global.fontColor
                                font.pixelSize: 16
                            }
                        }
                    }
                }
            }
        }

        text: ""
        color: Global.fontColor
        font: Global.font
    }
}
