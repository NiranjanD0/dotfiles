-- put former exec-once commands inside the func and former exec commands outside
hl.on("hyprland.start", function ()

    -- Bar, wallpaper
    hl.exec_cmd("$HOME/.config/hypr/hyprland/scripts/start_geoclue_agent.sh")
    -- dms.service is started automatically by systemd (hyprland-session.target)
    hl.exec_cmd("$HOME/.config/hypr/custom/scripts/__restore_video_wallpaper.sh")

    -- Core components (authentication, lock screen, notification daemon)
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("dbus-update-activation-environment --all")
    hl.exec_cmd("sleep 1 && dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") -- Some fix idk

    -- Audio
    hl.exec_cmd("easyeffects --hide-window --service-mode")

    -- Clipboard: history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Cursor: dynamically use theme and size configured in DMS settings
    local cursorTheme = os.getenv("HYPRCURSOR_THEME") or os.getenv("XCURSOR_THEME") or "Breeze_Light"
    local cursorSize = os.getenv("HYPRCURSOR_SIZE") or os.getenv("XCURSOR_SIZE") or "21"
    hl.exec_cmd("hyprctl setcursor " .. cursorTheme .. " " .. cursorSize)
end)
