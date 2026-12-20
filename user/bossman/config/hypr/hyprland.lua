-- hyprland.lua (converted from hyprland.conf)

local mod = "SUPER"

----------------------------------------------------------------------
-- Autostart (dbus/systemd session target is handled by home-manager)
----------------------------------------------------------------------
hl.on("hyprland.start", function()
  hl.exec_cmd("@waybar@")
  hl.exec_cmd("@swaybg@ -o eDP-1 -i @wallpaper@ -m fill")
end)


----------------------------------------------------------------------
-- Environment
----------------------------------------------------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

----------------------------------------------------------------------
-- Monitors
----------------------------------------------------------------------
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "",      mode = "preferred", position = "auto", scale = "auto" })

----------------------------------------------------------------------
-- Animations
----------------------------------------------------------------------
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })

hl.animation({ leaf = "global",          enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",          enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",         enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",       enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",      enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",          enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",         enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",            enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",          enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",        enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",       enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",    enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",   enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",      enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",    enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut",   enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",      enabled = true, speed = 7,    bezier = "quick" })

----------------------------------------------------------------------
-- Config sections
----------------------------------------------------------------------
hl.config({
  animations = {
    enabled = true,
  },

  decoration = {
    active_opacity   = 1.0,
    inactive_opacity = 1.0,
    rounding         = 10,
    rounding_power   = 2,

    blur = {
      enabled   = true,
      passes    = 1,
      size      = 3,
      vibrancy  = 0.1696,
    },

    shadow = {
      color        = "rgba(1a1a1aee)",
      enabled      = true,
      range        = 4,
      render_power = 3,
    },
  },

  dwindle = {
    preserve_split = true,
  },

  general = {
    allow_tearing    = false,
    border_size      = 2,
    gaps_in          = 5,
    gaps_out         = 10,
    layout           = "dwindle",
    resize_on_border = false,

    col = {
      active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },
  },

  input = {
    follow_mouse = 1,
    kb_layout    = "gb",
    sensitivity  = 0,

    touchpad = {
      natural_scroll = false,
    },
  },

  master = {
    new_status = "master",
  },

  misc = {
    disable_hyprland_logo   = false,
    force_default_wallpaper = -1,
  },
})

----------------------------------------------------------------------
-- Keybinds
----------------------------------------------------------------------
hl.bind(mod .. " + X", hl.dsp.exec_cmd("@powermenu@"))
hl.bind(mod .. " + Q", hl.dsp.exec_cmd("@alacritty@"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd("@firefox@"))
-- hl.bind(mod .. " + E", hl.dsp.exec_cmd("@dolphin@"))
hl.bind(mod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + R", hl.dsp.exec_cmd("@launcher@"))
hl.bind(mod .. " + D", hl.dsp.window.close())
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"))

-- Focus movement
hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Workspaces 1-10 (key 0 -> workspace 10)
for i = 1, 10 do
  local key = i % 10
  hl.bind(mod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
  hl.bind(mod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end

-- Special workspace
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Volume / brightness (bindel = locked + repeating)
local wpctl = "@wpctl@"
local brightnessctl = "@brightnessctl@"

hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(wpctl .. " set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(wpctl .. " set-volume @DEFAULT_AUDIO_SINK@ 5%-"),        { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(wpctl .. " set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(wpctl .. " set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(brightnessctl .. " -e4 -n2 set 5%+"),                    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(brightnessctl .. " -e4 -n2 set 5%-"),                    { locked = true, repeating = true })

-- Media keys (bindl = locked)
local playerctl = "@playerctl@"

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(playerctl .. " next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(playerctl .. " play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(playerctl .. " play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(playerctl .. " previous"),   { locked = true })

-- Mouse binds (bindm)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

----------------------------------------------------------------------
-- Window rules
----------------------------------------------------------------------
hl.window_rule({
  name  = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name  = "fix-xwayland-drags",
  match = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },
  no_focus = true,
})

----------------------------------------------------------------------
-- Gestures
----------------------------------------------------------------------
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
