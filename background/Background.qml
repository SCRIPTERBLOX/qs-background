import QtQuick
import Qt.labs.platform
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Io

Variants{
  model: Quickshell.screens
  PanelWindow {
    id: bgRoot
    readonly property string homePath: StandardPaths.standardLocations(StandardPaths.HomeLocation)[0]
    required property var modelData
    screen: modelData
    anchors{
      top: true
      left: true
      right: true
      bottom: true
    }
    color: "transparent"
    
    Component.onCompleted: {
      if (this.WlrLayershell !== null) {
        this.WlrLayershell.layer = WlrLayer.Background;
      }
    }
    
    Image{
      id: wallpaper
      opacity: 1
      source: homePath + `/Pictures/CoolWallpapers/Balcony/Element0.png`
      sourceSize{
        width: bgRoot.screen.width
        height: bgRoot.screen.height
      }
    }

    PanelWindow {
      id: mouseWindow
	    anchors {
		    top: true
		    left: true
		    right: true
		    bottom: true
	    }
	    color: "transparent"
	    mask: Region { }
            
      Component.onCompleted: {
        if (this.WlrLayershell !== null) {
          this.WlrLayershell.layer = WlrLayer.Overlay;
        }
      }
      
      Timer {
        id: cursorTimer
        interval: 32 // ~60Hz polling for smooth animation
        running: true
        repeat: true
        
        onTriggered: {
          cursorProcess.running = false;
          cursorProcess.running = true;
        }
      }
      
      Process {
        id: cursorProcess
        command: ["hyprctl", "cursorpos"]
        running: true
        
        stdout: SplitParser {
          onRead: data => {
            var coords = data.trim().split(",");
            if (coords.length === 2) {
              var cursorX = parseInt(coords[0]);
              var cursorY = parseInt(coords[1]);
              
              var parallaxX = Math.round(cursorX/200);
              wallpaper.x = -parallaxX;
              wallpaper2.x = -75 - Math.round(cursorX/100);
              wallpaper3.x = -210 - Math.round(cursorX/75);
              wallpaper4.x = -400 - Math.round(cursorX/50);
            }
          }
        }
      }
    }

    Image{
      id: wallpaper2
      opacity: 1
      source: homePath + `/Pictures/CoolWallpapers/Balcony/Element1.png`
      y: -30
      sourceSize {
        width: bgRoot.screen.width*1.075
        height: bgRoot.screen.height*1.075
      }
    }

    Image{
      id: wallpaper3
      opacity: 1
      y: -110
      source: homePath + `/Pictures/CoolWallpapers/Balcony/Element2.png`
      sourceSize{
        width: bgRoot.screen.width*1.2
        height: bgRoot.screen.height*1.2
      }
    }

    Image{
      id: wallpaper4
      opacity: 1
      y: -100
      source: homePath + `/Pictures/CoolWallpapers/Balcony/Element3.png`
      sourceSize{
        width: bgRoot.screen.width*1.2
        height: bgRoot.screen.height*1.2
      }
    }
  }
}
