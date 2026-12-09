-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Window corner radius: vicshell's Corners setting (Appearance), read from
-- its settings.json so the bar, popups and windows share one value.
-- vicshell reloads this config when the setting changes. 8 (vicshell's
-- default) if the file or the value is missing.
local function vicshell_corner_radius()
    local state = os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")
    local file = io.open(state .. "/vicshell/settings.json")
    if not file then return nil end
    local text = file:read("a")
    file:close()
    return tonumber(text:match('"cornerRadius"%s*:%s*(%d+)'))
end

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 8,

        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = vicshell_corner_radius() or 8,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})
