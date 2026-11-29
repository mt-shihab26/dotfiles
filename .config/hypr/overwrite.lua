-- require("hypr.overwrite")

hl.config {
    input = {
        -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt.
        kb_layout = "us,bd",
        kb_variant = ",probhat",
        -- caps:escape makes the Caps Lock key an extra Escape.
        kb_options = "caps:escape,grp:alts_toggle",

        touchpad = {
            tap_to_click = true,
            clickfinger_behavior = true,
            natural_scroll = true,
            drag_3fg = 1,
        },
    },
    misc = {
        -- No "Application Not Responding" dialog: it pops up whenever a program is paused in a debugger.
        enable_anr_dialog = false,
    },
}

-- Switch workspaces with ALT + [1-9] (code:10-code:18 are the number-row keys).
o.bind("ALT + code:10", "Switch to workspace 1", hl.dsp.focus { workspace = "1" })
o.bind("ALT + code:11", "Switch to workspace 2", hl.dsp.focus { workspace = "2" })
o.bind("ALT + code:12", "Switch to workspace 3", hl.dsp.focus { workspace = "3" })
o.bind("ALT + code:13", "Switch to workspace 4", hl.dsp.focus { workspace = "4" })
o.bind("ALT + code:14", "Switch to workspace 5", hl.dsp.focus { workspace = "5" })
o.bind("ALT + code:15", "Switch to workspace 6", hl.dsp.focus { workspace = "6" })
o.bind("ALT + code:16", "Switch to workspace 7", hl.dsp.focus { workspace = "7" })
o.bind("ALT + code:17", "Switch to workspace 8", hl.dsp.focus { workspace = "8" })
o.bind("ALT + code:18", "Switch to workspace 9", hl.dsp.focus { workspace = "9" })

-- Free Left Alt + Right Alt for the layout toggle (grp:alts_toggle) above:
-- Omarchy binds it to push-to-talk dictation by default.
hl.unbind("ALT + Alt_R")

-- Dictation: F9 only (hold to talk). Toggles disabled for now.
hl.unbind("ALT + SPACE")
if o.dictation_installed and o.dictation_installed() then
    -- o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
    o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

-- Cycle wallpaper on startup.
o.launch_on_start "wallpaper-cycle"

-- Clear clipboard manager history.
o.bind("CTRL + SHIFT + DELETE", "Clear clipboard history", "clipboard-clear")

-- Restart the Omarchy shell.
o.bind("SUPER + CTRL + ALT + S", "Restart Omarchy shell", "omarchy restart shell")

-- Use KDE apps in place of Omarchy's GNOME defaults (installed by the per-app scripts in setup/os).
-- Dolphin needs the arch- menu prefix to populate "Open With" outside Plasma.
hl.env("XDG_MENU_PREFIX", "arch-")

hl.unbind("SUPER + SHIFT + F")
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", "setsid uwsm-app -- dolphin --new-window")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", 'setsid uwsm-app -- dolphin --new-window "$(omarchy cmd terminal cwd)"')

-- File manager scratchpad (vaxry style): one Dolphin, tagged files-scratchpad,
-- lives hidden on Omarchy's scratchpad (SUPER + S) from login. SUPER + E moves it onto the current
-- workspace, and pressing it again sends it back to the scratchpad.
local FILES = "special:scratchpad"
local FILES_TAG = "files-scratchpad"
local FILES_CMD = "uwsm-app -- dolphin --new-window"

local function files_window()
    for _, window in ipairs(hl.get_windows()) do
        local tags = window.tags
        if type(tags) == "string" then
            tags = { tags }
        end
        for _, tag in ipairs(tags or {}) do
            -- Rule-applied tags are reported with a trailing "*".
            if tag:match("^" .. FILES_TAG:gsub("%-", "%%-") .. "%*?$") then
                return window
            end
        end
    end
end

hl.on("hyprland.start", function()
    hl.exec_cmd(FILES_CMD, { workspace = FILES .. " silent", tag = "+" .. FILES_TAG })
end)

function o.toggle_files_scratchpad()
    local window = files_window()
    local monitor = hl.get_active_monitor()
    local current = monitor and monitor.active_workspace

    if not window then
        -- It was closed: start a new one right here.
        hl.exec_cmd(FILES_CMD, { tag = "+" .. FILES_TAG })
    elseif window.workspace and window.workspace.name == FILES then
        if current then
            hl.dispatch(hl.dsp.window.move({ workspace = tostring(current.id), follow = true, window = window }))
        end
        hl.dispatch(hl.dsp.focus({ window = window }))
    else
        hl.dispatch(hl.dsp.window.move({ workspace = FILES, follow = false, window = window }))
    end
end
o.bind("SUPER + E", "Toggle file manager scratchpad", o.toggle_files_scratchpad)

-- Float Okular like Omarchy floats Evince.
o.window("org.kde.okular", { tag = "+floating-window" })

-- Float Kate like a gedit-style scratch editor.
o.window("org.kde.kate", { tag = "+floating-window" })

-- Open Blender's file picker (File > Open / Import / Export) large and centered instead of its small default.
-- It opens titled "File Browser" and renames itself to "Blender File View" afterwards, so match both.
o.window({ class = "blender", title = "^(File Browser|Blender File View)$" }, {
    float = true,
    center = true,
    size = { "monitor_w*0.8", "monitor_h*0.8" },
})
