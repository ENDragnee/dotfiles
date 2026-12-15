import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.Widgets
import qs.Modules.Plugins

// Owns read mode: the overlay windows and the IPC target.
//
// niri has no screen colour filter. Instead, a niri layer-rule for the
// "dms:read-mode" namespace (in niri/my-config.kdl) sets a background effect
// with saturation 0 and no blur, so niri renders everything behind this
// transparent overlay in grayscale. Toggling is just showing or hiding the
// overlay; the niri config never changes.
//
// State lives in the plugin global var "active", shared with the CC tile, and
// is saved so read mode survives a shell restart.
PluginComponent {
    id: root

    PluginGlobalVar {
        id: activeVar
        varName: "active"
        defaultValue: false
    }

    readonly property bool active: activeVar.value === true

    onActiveChanged: pluginService?.savePluginData(pluginId, "active", active)

    Variants {
        model: root.active ? Quickshell.screens : []

        PanelWindow {
            required property var modelData
            screen: modelData

            WlrLayershell.namespace: "dms:read-mode"
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            exclusionMode: ExclusionMode.Ignore

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }

            color: "transparent"
            // Empty input region: clicks pass through to the windows below.
            mask: Region {}
        }
    }

    IpcHandler {
        target: "readMode"

        function toggle(): string {
            activeVar.set(!root.active);
            return root.active ? "on" : "off";
        }

        function on(): string {
            activeVar.set(true);
            return "on";
        }

        function off(): string {
            activeVar.set(false);
            return "off";
        }

        function status(): string {
            return root.active ? "on" : "off";
        }
    }

    Component.onCompleted: {
        if (pluginService?.loadPluginData(pluginId, "active", false) === true)
            activeVar.set(true);
    }
}
