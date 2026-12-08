import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtWebEngine 1.10
import CSBrowserModule 1.0



ApplicationWindow {
    id: window
    visible: true
    width: 1200
    height: 800
    title: "CSBrower"

    // Obiectul conectat la C#
    BrowserBackend { id: backend }
    property string localHomeUrl: backend.getHomeUrl()

    ListModel { id: tabModel }
    property int currentTab: 0

    function addNewTab(targetUrl) {
        tabModel.append({ "title": "Home", "pageUrl": targetUrl });
        currentTab = tabModel.count - 1;
    }

    function closeTab(idx) {
        tabModel.remove(idx);
        if (tabModel.count === 0) {
            Qt.quit();
        } else if (currentTab >= tabModel.count) {
            currentTab = tabModel.count - 1;
        }
    }

    Component.onCompleted: addNewTab(localHomeUrl)

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            Layout.fillWidth: true
            Layout.margins: 5
            spacing: 5

            Button { text: "<"; onClicked: webStack.children[currentTab].goBack() }
            Button { text: ">"; onClicked: webStack.children[currentTab].goForward() }
            Button { text: "↑"; onClicked: webStack.children[currentTab].url = localHomeUrl }

            TextField {
                id: urlInput
                Layout.fillWidth: true
                placeholderText: "Introdu URL sau caută..."
                onAccepted: goBtn.clicked()
            }

            Button {
                id: goBtn
                text: "GO"
                onClicked: {
                    var q = urlInput.text.trim();
                    if (!q) return;
                    if (!q.includes(".") || q.includes(" ")) {
                        q = "https://google.com" + encodeURIComponent(q);
                    } else if (!q.startsWith("http") && !q.startsWith("file")) {
                        q = "https://" + q;
                    }
                    webStack.children[currentTab].url = q;
                }
            }

            Button { text: "tab+"; onClicked: addNewTab(localHomeUrl) }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.preferredHeight: 38
            ScrollBar.horizontal.policy: ScrollBar.AsNeeded

            Row {
                spacing: 3
                Repeater {
                    model: tabModel
                    delegate: Rectangle {
                        width: 150
                        height: 32
                        color: currentTab === index ? "#ffffff" : "#dcdcdc"
                        border.color: "#aaaaaa"

                        RowLayout {
                            anchors.fill: parent
                            anchors.margins: 4
                            Text {
                                text: model.title
                                elide: Text.ElideRight
                                Layout.fillWidth: true
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: currentTab = index
                                }
                            }
                            Button {
                                text: "X"
                                Layout.preferredWidth: 24
                                Layout.preferredHeight: 24
                                onClicked: closeTab(index)
                            }
                        }
                    }
                }
            }
        }

        StackLayout {
            id: webStack
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: currentTab

            Repeater {
                model: tabModel
                delegate: WebEngineView {
                    url: model.pageUrl
                    onTitleChanged: tabModel.setProperty(index, "title", title || "Pagina")
                    onUrlChanged: {
                        if (currentTab === index) {
                            urlInput.text = url.toString();
                        }
                    }
                }
            }
        }
    }
}
