-- Hyprland main config; the modules live in ./configs.

require("configs/environment")
require("configs/input")
require("configs/keybindings")
require("configs/look_and_feel")
require("configs/window_rules")

-- Monitors: hardware-specific values are env-overridable.
local main_output = os.getenv("HYPR_MONITOR_MAIN") or "HDMI-A-1"
local main_mode = os.getenv("HYPR_MONITOR_MAIN_MODE") or "1920x1080@74.97"
local main_scale = tonumber(os.getenv("HYPR_MONITOR_MAIN_SCALE")) or 1
local internal_output = os.getenv("HYPR_MONITOR_INTERNAL") or "eDP-1"
local internal_mode = os.getenv("HYPR_MONITOR_INTERNAL_MODE") or "1920x1080@60"
local internal_pos = os.getenv("HYPR_MONITOR_INTERNAL_POSITION") or "1920x0"
local internal_scale = tonumber(os.getenv("HYPR_MONITOR_INTERNAL_SCALE")) or 1.5

-- Primary output at the origin.
hl.monitor({
  output = main_output,
  mode = main_mode,
  position = "0x0",
  scale = main_scale,
})

-- Laptop panel: disabled by default, toggle with SUPER+P.
hl.monitor({
  output = internal_output,
  mode = internal_mode,
  position = internal_pos,
  scale = internal_scale,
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
