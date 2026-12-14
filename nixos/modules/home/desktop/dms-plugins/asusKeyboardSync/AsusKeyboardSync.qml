import QtQuick
import Quickshell.Io
import qs.Common
import qs.Modules.Plugins

// Pushes a theme colour to the ASUS Aura keyboard through asusctl
// whenever the shell theme (stock, custom or matugen) changes.
PluginComponent {
    id: root

    // Which Theme colour role drives the keyboard.
    property string colorRole: pluginData.colorRole || "primary"
    // Aura effect: "static" uses one colour, "breathe" fades primary and secondary.
    property string effect: pluginData.effect || "static"
    // Material dark-mode accents are pastel and look washed out on LEDs.
    property bool vivid: pluginData.vivid ?? true

    readonly property color sourceColor: Theme[colorRole] ?? Theme.primary
    readonly property color breatheColor: colorRole === "secondary" ? Theme.primary : Theme.secondary

    property string lastCommand: ""

    function toLed(c) {
        // Keep near-grey themes grey; push everything else to full brightness.
        if (!vivid || c.hsvSaturation < 0.1)
            return c;
        return Qt.hsva(c.hsvHue, Math.max(c.hsvSaturation, 0.85), 1.0, 1.0);
    }

    function hex(c) {
        const h = v => Math.round(v * 255).toString(16).padStart(2, "0");
        return h(c.r) + h(c.g) + h(c.b);
    }

    function buildCommand() {
        const a = hex(toLed(sourceColor));
        if (effect === "breathe")
            return ["asusctl", "aura", "effect", "breathe", "--colour", a, "--colour2", hex(toLed(breatheColor)), "--speed", "low"];
        return ["asusctl", "aura", "effect", "static", "-c", a];
    }

    function apply() {
        const cmd = buildCommand();
        const key = cmd.join(" ");
        // Theme switches fire several colour changes; skip repeats.
        if (key === lastCommand)
            return;
        lastCommand = key;
        auraProc.command = cmd;
        auraProc.running = true;
    }

    // Debounce: theme switches and matugen runs update roles one by one.
    Timer {
        id: debounce
        interval: 400
        onTriggered: {
            if (auraProc.running)
                restart();
            else
                root.apply();
        }
    }

    onSourceColorChanged: debounce.restart()
    onBreatheColorChanged: if (effect === "breathe") debounce.restart()
    onEffectChanged: debounce.restart()
    onVividChanged: debounce.restart()
    onColorRoleChanged: debounce.restart()

    Process {
        id: auraProc
        stderr: StdioCollector {
            onStreamFinished: {
                if (text.trim())
                    console.warn("asusKeyboardSync:", text.trim());
            }
        }
        onExited: exitCode => {
            if (exitCode !== 0) {
                console.warn("asusKeyboardSync: asusctl exited with", exitCode);
                // Allow a retry on the next change.
                root.lastCommand = "";
            }
        }
    }

    Component.onCompleted: debounce.restart()
}
