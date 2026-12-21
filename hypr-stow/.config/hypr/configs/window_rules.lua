-- Floats, sizes and layer effects.
local function float(name, match)
  hl.window_rule({ name = name, match = match, float = true })
end

-- Ignore ghost/transient XWayland windows
hl.window_rule({
  name = "ignore-ghost-xwayland",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})

-- Float dialogs & popups
float("float-dialogs", {
  class = "^(pavucontrol|file_progress|confirm|dialog|download|notification|error|splash|confirmreset)$",
})

float("float-titles", {
  title = "^(Open File|Select a file|Choose Files|Save As|Library Preferences|Settings|Preferences|About)$",
})

float("float-cursor", {
  class = "^\\(Cursor\\)$",
})

-- Size & position
hl.window_rule({
  name = "pavucontrol-size",
  match = {
    class = "^(pavucontrol)$",
  },
  size = { 800, 600 },
  center = true,
})

-- Noctalia animates its own surfaces; Hyprland's layer fade would double it.
hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})

-- Blur for Noctalia's bar, panels and toasts (one pass, as configured globally).
hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

-- Noctalia Settings window: floating, phone-ish aspect ratio.
hl.window_rule({
  name = "noctalia-settings",
  match = {
    class = "dev.noctalia.Noctalia",
  },
  float = true,
  size = "monitor_w*0.5625 monitor_h*0.85",
  center = true,
})

hl.window_rule({
  name = "suppress-fullscreen-maximize",
  match = {
    float = true,
  },
  suppress_event = "fullscreen maximize",
})
