import QtQuick
import qs.Widgets
import qs.Modules.Plugins

// Control Center tile. The daemon owns the overlay; this only flips the
// shared "active" flag.
PluginComponent {
    id: root

    PluginGlobalVar {
        id: activeVar
        varName: "active"
        defaultValue: false
    }

    readonly property bool active: activeVar.value === true

    ccWidgetIcon: "menu_book"
    ccWidgetPrimaryText: "Read Mode"
    ccWidgetSecondaryText: active ? "Grayscale" : "Off"
    ccWidgetIsActive: active

    onCcWidgetToggled: activeVar.set(!active)
}
