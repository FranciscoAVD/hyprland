---------------------
---- MY PROGRAMS ----
---------------------

-- Shared values used by other modules (keybinds, rules, ...)
return {
    terminal    = "xdg-terminal-exec",  -- default terminal: ~/.config/xdg-terminals.list
    fileManager = "dolphin",
    menu        = "qs ipc -c vicshell call launcher toggle",  -- vicshell's launcher
    browser     = [[sh -c 'gtk-launch "$(xdg-settings get default-web-browser)"']],  -- default browser: ~/.config/mimeapps.list
    workspaces  = 6,
}
