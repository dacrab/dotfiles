-- Hyprland main config; the modules live in ./configs.

require("configs/environment")
require("configs/input")
require("configs/keybindings")
require("configs/look_and_feel")
require("configs/window_rules")

-- Monitors. The laptop panel is disabled by default; toggle with SUPER+P.
hl.monitor({
  output = "HDMI-A-1",
  mode = "1920x1080@74.97",
  position = "0x0",
  scale = 1,
})

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080@60",
  position = "1920x0",
  scale = 1.5,
  disabled = true,
})

-- Autostart. Each entry is skipped when the program is missing, so this
-- config still starts on a machine without vicinae/ashell/hyprpaper.
local function autostart(program, args)
  hl.exec_cmd(
    "command -v " .. program .. " >/dev/null && exec " .. program .. (args and (" " .. args) or "")
  )
end

hl.on("hyprland.start", function()
  hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/session-init")
  autostart("hyprpaper")
  autostart(os.getenv("HOME") .. "/.local/bin/random-wall")
  -- vicinae is started by vicinae.service (systemd user unit), not here:
  -- launching it twice registered a duplicate tray icon.
  -- user-local build: ~/.local/bin is not on Hyprland's PATH
  autostart(os.getenv("HOME") .. "/.local/bin/ashell")
end)
