-- ==================
-- ESSENTIAL ENV (Lua)
-- ==================

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

local home_dir = os.getenv("HOME") or ""
hl.env("XDG_DATA_DIRS", home_dir .. "/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/usr/local/share:/usr/share")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_USE_PORTAL", "1")
hl.env("XDG_MENU_PREFIX", "plasma-")

hl.env("TERM", "kitty -1")
hl.env("CHROME_EXECUTABLE", "google-chrome-stable")

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "20")
