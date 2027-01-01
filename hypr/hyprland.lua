-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
	output = "desc:Shenzhen KTC Technology Group H27T22S",
	mode = "2560x1440@180",
	position = "0x0",
	scale = "1.333333",
	cm = "srgb",
	sdrsaturation = 1.3,
})

hl.monitor({
	output = "desc:Samsung Electric Company F27G3xTF",
	mode = "1920x1080@144",
	position = "1920x0",
	scale = "1",
	cm = "srgb",
})

-- Adaptive sync. 0 = off, 1 = always, 2 = fullscreen only.
-- 3 = fullscreen + game/video content type only.
-- Always-on VRR across two panels with different refresh ceilings
-- (180Hz + 144Hz) flickers on NVIDIA. 2 (any fullscreen) still made the
-- Samsung DP-1 flicker black with Firefox F11 while scrolling on DP-2
-- (2026-12-09): a static page drops DP-1 toward its VRR floor. Firefox
-- reports contentType none, so 3 keeps VRR for games only.
hl.config({
	misc = {
		vrr = 3,
	},
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty"
local fileManager = "nemo"
local browser = "firefox"
local music = "spotify"
local launcher = "rofi -show drun -show-icons"
local runner = "rofi -show run"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	hl.exec_cmd(
		"sh -c 'dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE QT_QPA_PLATFORMTHEME XCURSOR_THEME XCURSOR_SIZE HYPRCURSOR_THEME HYPRCURSOR_SIZE; hyprctl setcursor Bibata-Modern-Ice 24; systemctl --user start swaync.service & (while true; do waybar; sleep 1; done) & /usr/lib/polkit-kde-authentication-agent-1 & hyprpaper & hypridle & hyprsunset & wl-paste --watch cliphist store & (until hyprctl hyprpaper listactive >/dev/null 2>&1; do sleep 0.1; done; hyprctl hyprpaper wallpaper \",$HOME/Pictures/Wallpapers/batman-beyond.jpg\") & '"
	)
	-- graphical-session.target is never active here, so the enabled unit won't autostart
	hl.exec_cmd("sh -c 'dbus-update-activation-environment --systemd WAYLAND_DISPLAY; systemctl --user start hyprwhspr'")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")

-- Force Warp terminal to use native Wayland instead of XWayland (fixes
-- blurry rendering on fractional-scale monitors, WARP_ENABLE_WAYLAND is
-- Warp's own opt-in flag, unrelated to winit's WINIT_UNIX_BACKEND)
hl.env("WARP_ENABLE_WAYLAND", "1")
-- XWayland renders at native resolution (no blocky upscaling); Steam scales its own UI
hl.config({ xwayland = { force_zero_scaling = true } })
hl.env("STEAM_FORCE_DESKTOPUI_SCALING", "1.33")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 10,

		border_size = 1,

		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "master",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		screen_shader = "/home/pj/.config/hypr/shaders/vibrance-strong.glsl",

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Motion: ease-out arrivals, quicker exits, no overshoot. Speed is in 100ms.
hl.curve("ease", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.curve("exit", { type = "bezier", points = { { 0.4, 0 }, { 1, 1 } } })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "ease", style = "popin 90%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "ease", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "exit", style = "popin 92%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "ease" })

-- Layers
hl.animation({ leaf = "layersIn", enabled = true, speed = 2.5, bezier = "ease", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.8, bezier = "exit", style = "fade" })

-- Fade
hl.animation({ leaf = "fade", enabled = true, speed = 2.5, bezier = "ease" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.5, bezier = "ease" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.5, bezier = "exit" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 2.5, bezier = "ease" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 2.5, bezier = "ease" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 2.5, bezier = "ease" })
hl.animation({ leaf = "fadeDpms", enabled = true, speed = 4, bezier = "ease" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 2.5, bezier = "ease" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "ease", style = "slidefade 20%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "ease", style = "slidefadevert 20%" })
-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "desc:Shenzhen KTC Technology Group H27T22S" })
end
for i = 6, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "desc:Samsung Electric Company F27G3xTF" })
end

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		disable_splash_rendering = true,
	},

	-- NVIDIA direct scanout leaves layer-shell surfaces (wlogout, hyprlock)
	-- stale on the non-focused monitor until a damage event (mouse move) forces
	-- a repaint. Keeping it off trades a little power draw for correct rendering.
	render = {
		direct_scanout = false,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		repeat_rate = 25,
		repeat_delay = 300,

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
			scroll_factor = 0.2,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local secondMod = "SUPER + SHIFT"
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)

hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(music))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(launcher))
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(runner))
hl.bind(secondMod .. " + X", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
--
hl.bind(secondMod .. " + Q", hl.dsp.exec_cmd("pidof wlogout || wlogout"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(launcher))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + hlkj
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

-- Move focus with secondMod + arrow keys
hl.bind(secondMod .. " + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(secondMod .. " + l", hl.dsp.window.move({ direction = "right" }))
hl.bind(secondMod .. " + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(secondMod .. " + j", hl.dsp.window.move({ direction = "down" }))

hl.bind(secondMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(secondMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(secondMod .. " + P", hl.dsp.exec_cmd("~/.local/bin/hyprshot-region"))
hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd("~/.local/bin/hyprshot-region-quick"))
hl.bind(secondMod .. " + W", hl.dsp.exec_cmd("~/.local/bin/desktop-theme-switch.sh"))
hl.bind(secondMod .. " + G", hl.dsp.exec_cmd("~/.local/bin/theme-from-wallpaper.sh"))
hl.bind(secondMod .. " + V", hl.dsp.exec_cmd("hyprshade toggle vibrance-strong"))
hl.bind(secondMod .. " + N", hl.dsp.exec_cmd("~/.local/bin/hyprsunset-toggle.sh"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("~/.local/bin/keybind-cheatsheet.sh"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("rofimoji"))

-- Task manager (Windows-style shortcut)
hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("missioncenter"))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Minimize to special:minimized, restore from a list
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("~/.config/waybar/scripts/minimize.py hide"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("~/.config/waybar/scripts/minimize.py menu"))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	-- Fix some dragging issues with XWayland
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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

hl.layer_rule({
	name = "blur-wlogout",
	match = { namespace = "^wlogout$" },
	blur = true,
})

hl.layer_rule({
	name = "blur-waybar",
	match = { namespace = "^waybar$" },
	blur = true,
	ignore_alpha = 0.3, -- gaps and glow stay unblurred
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.config({
	exec_once = {
		"nm-applet --indicator",
	},
})

debug = false

-----------------------
---- HYPRWHSPR STT ----
-----------------------

-- Push-to-talk: hold to record, release to stop
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("hyprwhspr record start"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("hyprwhspr record stop"), { release = true })
