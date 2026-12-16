{
  flake.modules.homeManager.terminal = {
    programs.wezterm = {
      enable = true;
      extraConfig = ''
        local wezterm = require("wezterm")
        local conf = wezterm.config_builder()
        local act = wezterm.action

        conf.term = "wezterm"

        -- Fonts
        conf.font = wezterm.font({
        	family = "Fira Code",
        	harfbuzz_features = {
        		"calt",
        		"liga",
        		"dlig",
        		"cv01",
        		"cv02",
        		"cv06",
        		"cv14",
        		"ss04",
        		"ss02",
        	},
        })

        conf.font_rules = {
        	{
        		intensity = "Normal",
        		italic = true,
        		font = wezterm.font({ family = "Maple Mono", style = "Italic" }),
        	},
        	{
        		intensity = "Bold",
        		italic = false,
        		font = wezterm.font({ family = "Fira Code", weight = "DemiBold" }),
        	},
        	{
        		intensity = "Bold",
        		italic = true,
        		font = wezterm.font({ family = "Maple Mono", style = "Italic" }),
        	},
        }

        conf.line_height = 1.1
        conf.font_size = 11
        conf.front_end = "WebGpu"
        conf.webgpu_power_preference = "HighPerformance"

        -- Colors
        local custom = wezterm.color.get_builtin_schemes()["Catppuccin Mocha"]
        custom.background = "#11111b"
        conf.color_schemes = { ["catppuccin-custom"] = custom }
        conf.color_scheme = "catppuccin-custom"

        -- Window
        conf.window_padding = { left = 1, right = 1, top = 0, bottom = 0 }
        conf.window_decorations = "NONE"
        conf.text_background_opacity = 1.0
        conf.window_close_confirmation = "NeverPrompt"

        -- Inactive panes.
        conf.inactive_pane_hsb = {
        	saturation = 0.7,
        	brightness = 0.7,
        }

        -- Tabs / cursor
        conf.enable_tab_bar = false
        conf.default_cursor_style = "SteadyUnderline"
        conf.cursor_blink_rate = 500

        -- Misc
        conf.max_fps = 144
        conf.scrollback_lines = 2999
        conf.visual_bell = {
        	fade_in_duration_ms = 175,
        	fade_out_duration_ms = 175,
        }
        conf.check_for_updates = false
        conf.warn_about_missing_glyphs = true
        conf.term = "wezterm"
        -- Keybindings.
        local function pane_navigation_action(direction, fallback_direction)
        	return wezterm.action_callback(function(win, pane)
        		local num_panes = #win:active_tab():panes()
        		local pane_direction = num_panes == 2 and fallback_direction or direction
        		win:perform_action({ ActivatePaneDirection = pane_direction }, pane)
        	end)
        end
        conf.disable_default_key_bindings = true
        local mods = "ALT|SHIFT"
        conf.keys = {
        	{ mods = mods, key = "x", action = act.ActivateCopyMode },
        	{ mods = mods, key = "d", action = act.ShowDebugOverlay },
        	{ mods = mods, key = "v", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
        	{ mods = mods, key = "s", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
        	{ mods = mods, key = "h", action = pane_navigation_action("Left", "Prev") },
        	{ mods = mods, key = "l", action = pane_navigation_action("Right", "Next") },
        	{ mods = mods, key = "k", action = pane_navigation_action("Up", "Prev") },
        	{ mods = mods, key = "j", action = pane_navigation_action("Down", "Next") },
        	{ mods = mods, key = "t", action = act.SpawnTab("CurrentPaneDomain") },
        	{ mods = mods, key = "q", action = act.CloseCurrentPane({ confirm = true }) },
        	{ mods = mods, key = "y", action = act.CopyTo("Clipboard") },
        	{ mods = mods, key = "p", action = act.PasteFrom("Clipboard") },
        	{ mods = "ALT", key = "-", action = act.DecreaseFontSize },
        	{ mods = "ALT", key = "=", action = act.IncreaseFontSize },
        	{ mods = "ALT", key = "0", action = act.ResetFontSize },
        	{ mods = "ALT", key = "1", action = act.ActivateTab(0) },
        	{ mods = "ALT", key = "2", action = act.ActivateTab(1) },
        	{ mods = "ALT", key = "3", action = act.ActivateTab(2) },
        	{ mods = "ALT", key = "4", action = act.ActivateTab(3) },
        	{ mods = "ALT", key = "5", action = act.ActivateTab(4) },
        }
        return conf
      '';
    };
  };
}
