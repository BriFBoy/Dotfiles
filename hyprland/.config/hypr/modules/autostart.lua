hl.on("hyprland.start", function() hl.exec_cmd("noctalia") end)
hl.on(
	"hyprland.start",
	function() hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") end
)
