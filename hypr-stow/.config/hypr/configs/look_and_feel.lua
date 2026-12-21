hl.config({
  general = {
    gaps_in = 4,
    gaps_out = 8,
    border_size = 2,
    resize_on_border = true,
    hover_icon_on_border = true,
    extend_border_grab_area = 15,
    layout = "dwindle",

    col = {
      -- Nord accents; the full palette lives in the ghostty/starship configs.
      active_border = "rgb(81a1c1)",
      inactive_border = "rgb(3b4252)",
      nogroup_border = "rgb(4c566a)",
    },
  },

  decoration = {
    rounding = 10,
    rounding_power = 2.0,
    inactive_opacity = 0.92,
    dim_inactive = true,
    dim_strength = 0.1,

    -- One blur pass for the Vega 3 iGPU.
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      new_optimizations = true,
      noise = 0,
    },

    -- Cheaper than 12/3; shadow competes with window animation.
    shadow = {
      enabled = true,
      range = 8,
      render_power = 2,
      color = "rgba(00000040)",
    },
  },

  animations = {
    enabled = true,
  },
})

-- Times are deciseconds; unset values fall back to the 8ds default.
hl.curve("smooth", { type = "bezier", points = { { 0.2, 0.0 }, { 0.0, 1.0 } } })
hl.curve("soft", { type = "bezier", points = { { 0.4, 0.0 }, { 0.2, 1.0 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "smooth", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.5, bezier = "smooth", style = "popin 92%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "smooth" })

-- Open/close/switch fade together as one motion.
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.5, bezier = "soft" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.5, bezier = "soft" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 2.5, bezier = "soft" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 3, bezier = "soft" })

-- Unset popups inherit the 8ds global fade, which lags.
hl.animation({ leaf = "fadePopups", enabled = true, speed = 2, bezier = "soft" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "smooth", style = "slidefade 12%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "smooth", style = "slidefadevert -12%" })

-- Border must not lag behind fadeSwitch.
hl.animation({ leaf = "border", enabled = true, speed = 2, bezier = "soft" })

-- Fade only: noctalia animates its own content.
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "soft", style = "fade" })

-- Unset, it inherits 3ds and noctalia surfaces settle twice.
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 1, bezier = "linear" })
