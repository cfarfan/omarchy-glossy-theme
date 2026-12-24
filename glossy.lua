-- omarchy-glossy-theme: rounded windows that float on soft shadows, over
-- frosted-glass shell surfaces. Window content stays solid; the glass is in
-- the bar, dock, menus, notifications and overlays. It works with any
-- Omarchy theme: colours still come from the theme.
--
-- The bar and dock draw themselves see-through only when asked:
--   omarchy bar background glassy
--   omarchy dock background glassy
-- Omarchy's corner toggle (omarchy hyprland corners sharp|rounded) loads after
-- this file, so setting it overrides the corners here.

local CORNER = 12        -- px
local SMOOTHNESS = 4     -- rounding_power: 2 is a circle arc, higher is smoother
local SHADOW = 32        -- px of soft shadow around each window
local LIFT = 8           -- px the shadow falls below the window

hl.config({
  general = {
    -- A hairline in the theme's colours, rather than a frame.
    border_size = 1,
  },
  decoration = {
    rounding = CORNER,
    rounding_power = SMOOTHNESS,
    shadow = {
      enabled = true,
      range = SHADOW,
      render_power = 3,
      offset = "0 " .. LIFT,
      color = "rgba(00000059)",
      -- Windows in the background sit lower, with a lighter shadow.
      color_inactive = "rgba(00000030)",
    },
  },
})

-- Omarchy's frosted blur: on, unless the session renders on the CPU, where
-- blurring every frame would cost too much.
require("default.hypr.glass")()

-- Blur what's behind the shell's see-through surfaces, Omarchy's and the
-- cfarfan plugins' (omarchy-expose, omarchy-fullscreen-bar, omarchy-snap-preview).
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-dock|omarchy-dock-apps|omarchy-dock-preview|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr|omarchy-expose|omarchy-fullscreen-bar|omarchy-snap-preview)$" },
  blur = true,
  ignore_alpha = 0.3,
})
