# omarchy-glossy-theme

**Rounded windows on soft shadows, over frosted-glass shell surfaces, for
[Omarchy](https://omarchy.org/).** A Hyprland Lua module that works with any Omarchy theme:
colours and wallpapers still come from the theme, this changes the shape and the glass.

- **Rounded corners** (12 px) with a smooth, continuous curve rather than a plain arc.
- **Soft shadows** that lift each window slightly; windows in the background get a lighter one.
- **A hairline border** (1 px) in the theme's colours instead of a frame.
- **Frosted glass** behind the bar, dock, menus, notifications, OSD and other shell surfaces,
  and behind the [omarchy-expose](https://github.com/cfarfan/omarchy-expose),
  [omarchy-fullscreen-bar](https://github.com/cfarfan/omarchy-fullscreen-bar) and
  [omarchy-snap-preview](https://github.com/cfarfan/omarchy-snap-preview) overlays.

Window content stays solid, so text stays easy to read. Blur uses Omarchy's own frosted settings
and stays off when the session renders on the CPU.

## Install

```bash
git clone https://github.com/cfarfan/omarchy-glossy-theme.git ~/.config/hypr/omarchy-glossy-theme
```

Load it from `~/.config/hypr/hyprland.lua`, after `hypr.looknfeel` so it wins over the defaults:

```lua
require("hypr.looknfeel")
require("hypr.omarchy-glossy-theme.glossy")
```

Then let the bar and dock draw themselves see-through, so the blur shows:

```bash
omarchy bar background glassy
omarchy dock background glassy   # or auto: glassy once the workspace has a window
```

Check it with `hyprctl reload` followed by `hyprctl configerrors`.

## Tuning

The four numbers at the top of `glossy.lua` set the corner radius, corner smoothness, shadow size
and how far the shadow falls. Omarchy's corner toggle (`omarchy hyprland corners sharp|rounded`)
loads after this module, so setting it overrides the corners.

## License

[MIT](LICENSE)
