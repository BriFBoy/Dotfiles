require("variables")
require("modules.keybinds")
require("modules.autostart")
require("modules.look_and_feel")
require("modules.monitors")
require("modules.input")

hl.env("XCURSOR_SIZE", CURSOR_SIZE)
hl.env("HYPRCURSOR_SIZE", CURSOR_SIZE)
hl.env("QT_QPA_PLATFORMTHEME", QT_PLATFORM_THEME)

hl.config({
	misc = {
		force_default_wallpaper = 1,
		disable_hyprland_logo = false,
	},
})

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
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

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

require("noctalia").apply_theme()
