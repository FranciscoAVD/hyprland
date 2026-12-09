-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Qt apps read KDE's settings (kdeglobals): vicshell writes the active
-- palette there as a KDE colour scheme, so Dolphin and file dialogs match
hl.env("QT_QPA_PLATFORMTHEME", "kde")
