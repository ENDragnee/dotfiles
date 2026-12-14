import QtQuick
import qs.Common
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "asusKeyboardSync"

    SelectionSetting {
        settingKey: "colorRole"
        label: "Colour"
        description: "Theme colour sent to the keyboard"
        options: [
            {label: "Primary", value: "primary"},
            {label: "Secondary", value: "secondary"},
            {label: "Tertiary", value: "tertiary"},
            {label: "Surface tint", value: "surfaceTint"}
        ]
        defaultValue: "primary"
    }

    SelectionSetting {
        settingKey: "effect"
        label: "Effect"
        description: "Breathe fades between the chosen colour and a second theme colour"
        options: [
            {label: "Static", value: "static"},
            {label: "Breathe", value: "breathe"}
        ]
        defaultValue: "static"
    }

    ToggleSetting {
        settingKey: "vivid"
        label: "Vivid"
        description: "Boost saturation and brightness so pastel theme colours do not look white on the LEDs"
        defaultValue: true
    }
}
