--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local workspaces = require("conf.programs").workspaces

-- Persistent workspaces
for i = 1, workspaces do
    hl.workspace_rule({ workspace = tostring(i), persistent = true })
end

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- vicshell: blur behind its bar, notifications, launcher, power menu and popups, so
-- translucent backgrounds (Appearance > Background opacity) stay readable.
-- ignore_alpha = 0 skips fully transparent pixels, like the empty part of
-- the notifications' full-height window.
hl.layer_rule({
    name  = "blur-vicshell",
    match = { namespace = "^vicshell-(bar|notifications|launcher|power)$" },
    blur        = true,
    blur_popups = true,
    ignore_alpha = 0,
})

-- vicshell's capture picker shows a frozen frame of the screen: no
-- animation, so it lines up with the real screen instantly.
hl.layer_rule({
    name    = "no-anim-vicshell-capture",
    match   = { namespace = "^vicshell-capture$" },
    no_anim = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})


-- vicshell settings and palette editor windows (Quickshell FloatingWindows):
-- always float, centred
hl.window_rule({
    name  = "float-vicshell-settings",
    match = { class = "^org\\.quickshell$", title = "^vicshell (settings|palettes|new palette)$" },

    float  = true,
    center = true,
})
