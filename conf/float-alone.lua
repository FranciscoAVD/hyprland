-----------------------------
---- FLOAT LONE WINDOWS ----
-----------------------------

-- A window that's alone on its workspace floats, centred at a comfortable
-- size, instead of filling the screen. When another window joins it, it's
-- tiled again; when it's alone again, it floats again.
--
-- Only tiled windows count, so a dialog or a window you floated yourself
-- neither floats nor tiles anything, and windows you float or tile by hand
-- are left alone until the workspace's window count changes again.

-- Floating size, as a share of the monitor
local WIDTH, HEIGHT = 0.6, 0.7

-- Windows this module floated, by address
local autoFloated = {}
-- Last count of tiled (or auto-floated) windows, by workspace id
local lastCount = {}

local function addr(w) return "address:" .. w.address end

-- The windows on a workspace that take part: tiled ones, plus the one we
-- floated (it counts as tiled, it's only floating because it's alone).
local function participants(ws)
    local list = {}
    for _, w in ipairs(hl.get_workspace_windows(ws.id)) do
        if w.mapped and not w.hidden and (not w.floating or autoFloated[w.address]) then
            table.insert(list, w)
        end
    end
    return list
end

local function float(w)
    autoFloated[w.address] = true
    hl.dispatch(hl.dsp.window.float({ action = "enable", window = addr(w) }))
    local m = w.monitor
    if m then
        local scale = m.scale or 1
        hl.dispatch(hl.dsp.window.resize({
            x = math.floor(m.width / scale * WIDTH),
            y = math.floor(m.height / scale * HEIGHT),
            window = addr(w),
        }))
    end
    hl.dispatch(hl.dsp.window.center({ window = addr(w) }))
end

local function tile(w)
    autoFloated[w.address] = nil
    hl.dispatch(hl.dsp.window.float({ action = "disable", window = addr(w) }))
end

-- Act only when a workspace's count changes, so a window you float or tile
-- by hand stays that way until a window comes or goes.
local function reconcile()
    local seen = {}
    for _, ws in ipairs(hl.get_workspaces()) do
        local id = ws.id
        if id and id > 0 then  -- skip special workspaces
            seen[id] = true
            local list = participants(ws)
            local count = #list
            if count ~= lastCount[id] then
                if count == 1 then
                    if not list[1].floating then float(list[1]) end
                elseif count >= 2 then
                    for _, w in ipairs(list) do
                        if autoFloated[w.address] and w.floating then tile(w) end
                    end
                end
                lastCount[id] = count
            end
        end
    end
    for id in pairs(lastCount) do
        if not seen[id] then lastCount[id] = nil end
    end
    -- Forget closed windows
    local alive = {}
    for _, w in ipairs(hl.get_windows()) do alive[w.address] = true end
    for a in pairs(autoFloated) do
        if not alive[a] then autoFloated[a] = nil end
    end
end

-- Run after the event has been handled, so the window lists are current.
local function later()
    hl.timer(reconcile, { timeout = 1, type = "oneshot" })
end

for _, event in ipairs({ "window.open", "window.close", "window.destroy",
                         "window.move_to_workspace" }) do
    hl.on(event, later)
end
