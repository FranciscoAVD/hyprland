-- Hyprland config entry point.
-- Each group of settings lives in its own file under ./conf/
-- See https://wiki.hypr.land/configuring/

require("conf.monitors")       -- monitor layout
require("conf.programs")       -- shared program names / workspace count (returns a table)
require("conf.env")            -- environment variables
require("conf.permissions")    -- ecosystem permissions
require("conf.look-and-feel")  -- gaps, borders, decoration, blur, shadows
require("conf.animations")     -- curves and animations
require("conf.layouts")        -- dwindle / master / scrolling layout options
require("conf.misc")           -- misc + layer options
require("conf.input")          -- keyboard, mouse, touchpad, gestures, devices
require("conf.keybinds")       -- all key and mouse bindings
require("conf.rules")          -- window, layer and workspace rules
require("conf.float-alone")    -- a window alone on its workspace floats
require("conf.autostart")      -- programs launched on startup
