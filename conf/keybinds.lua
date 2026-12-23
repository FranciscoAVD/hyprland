---------------------
---- KEYBINDINGS ----
---------------------

local p = require("conf.programs")
local terminal, fileManager, menu, browser, workspaces =
    p.terminal, p.fileManager, p.menu, p.browser, p.workspaces

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))  -- toggles; keeps the bar and gaps
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))  -- toggles
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, workspaces-1 do
    local key = i % workspaces
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + " .. workspaces,             hl.dsp.focus({ workspace = workspaces }))
hl.bind(mainMod .. " + SHIFT + " .. workspaces,     hl.dsp.window.move({ workspace = workspaces }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- vicshell: themes within the genre, genres, fonts
hl.bind(mainMod .. " + bracketright",         hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call theme cyclePalette"))
hl.bind(mainMod .. " + bracketleft",          hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call theme prevPalette"))
hl.bind(mainMod .. " + ALT + bracketright", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call theme cycleGenre"))
hl.bind(mainMod .. " + ALT + bracketleft",  hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call theme prevGenre"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call theme cycleFont"))

-- vicshell widget launcher: search the bar's widgets and open one
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call widgets toggle"))

-- vicshell notifications: the notification center, and do not disturb
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call notifications toggle"))
hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call notifications toggleDnd"))

-- vicshell passwords (pass)
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call pass toggle"))

-- vicshell screen capture: Super+S (or Print) picks what to shoot,
-- Shift+Print shoots the focused screen, Super+Print records (again to stop)
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call capture screenshot"))
hl.bind("Print", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call capture screenshot"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call capture screen"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call capture record"))

-- vicshell clipboard history
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call clipboard toggle"))

-- vicshell lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call lock lock"))

-- vicshell power menu
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call power toggle"))

-- vicshell settings window
hl.bind(mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("qs ipc -p /usr/local/share/vicshell call settings toggle"))

-- Restart vicshell: a fresh process, unlike the live reload on file changes
-- (which can miss newly added QML files)
hl.bind(mainMod .. " + CTRL + R", hl.dsp.exec_cmd("qs kill -p /usr/local/share/vicshell; qs -p /usr/local/share/vicshell -d"))

-- vicshell test notifications, one per urgency: low, normal, critical
local notifyTest = "/usr/local/share/vicshell/scripts/test-notification.sh"
hl.bind(mainMod .. " + ALT + 1", hl.dsp.exec_cmd(notifyTest .. " low"))
hl.bind(mainMod .. " + ALT + 2", hl.dsp.exec_cmd(notifyTest .. " normal"))
hl.bind(mainMod .. " + ALT + 3", hl.dsp.exec_cmd(notifyTest .. " critical"))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
