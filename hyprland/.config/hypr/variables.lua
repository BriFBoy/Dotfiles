-- System-specific settings — edit this file when moving to a new machine.

-- Apps
TERMINAL = "alacritty"
BROWSER = "firefox"
FILE_MANAGER = "dolphin"
SCREENSHOT = "flameshot gui"
MENU = "noctalia msg panel-toggle launcher"
WALL_SWITCHER = "noctalia msg panel-toggle wallpaper"
LOCKSCREEN = "noctalia msg session lock"

-- Main modifier
MAIN_MOD = "SUPER"

-- Monitors — get output names with `hyprctl monitors`. Add/remove a line
-- here; monitor config and workspace rules follow automatically.
MONITORS = {
	{ output = "DP-1", mode = "1920x1080@144", position = "0x0", scale = 1 },
	{ output = "HDMI-A-1", mode = "1920x1080@60", position = "1920x0", scale = 1 },
}

-- Workspaces
WORKSPACES_PER_MONITOR = 3

-- Input
KB_LAYOUT = "no"
MOUSE_SENSITIVITY = -0.25

-- Environment
CURSOR_SIZE = "24"
QT_PLATFORM_THEME = "qt6ct"
