import QtQuick 2.15
import QtQuick.Controls 2.15

Column
{
  spacing: 0

  Text
  {
    id: dateLabel


    anchors
    {
      horizontalCenter: parent.horizontalCenter
    }

    renderType: Text.NativeRendering
    font.family: config.Font
    font.pointSize: config.DateSize
    color: config.DateColor

    function updateDate()
    {
      text = new Date().toLocaleDateString(Qt.locale(), config.DateFormat)
    }
  }

  Text
  {
    id: timeLabel

    anchors.horizontalCenter: parent.horizontalCenter

    renderType: Text.NativeRendering
    font.family: config.Font
    font.pointSize: config.TimeSize
    color: config.TimeColor

    function updateTime()
    {
      text = new Date().toLocaleTimeString(Qt.locale(), config.TimeFormat)
    }
  }

  Timer
  {
    interval: 1000
    repeat: true
    running: true
    onTriggered:
    {
      timeLabel.updateTime()
      dateLabel.updateDate()
    }
  }


  Component.onCompleted:
  {
    timeLabel.updateTime()
    dateLabel.updateDate()
  }
}