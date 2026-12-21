--  ____  _             _
-- |  _ \| |_   _  __ _(_)_ __  ___
-- | |_) | | | | |/ _` | | '_ \/ __|
-- |  __/| | |_| | (_| | | | | \__ \
-- |_|   |_|\__,_|\__, |_|_| |_|___/
--                |___/
-- ==============================================================================================
-- https://wiki.hypr.land/Plugins/Using-Plugins/
-- ==============================================================================================


hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

if hl.plugin.dynamic_cursors then
    hl.config({
        plugin = {
            dynamic_cursors = {
                enabled = true,
                mode = "stretch",

                -- Smooth elastic stretch (subtle on slow moves, snappy on flicks)
                stretch = {
                    limit = 3200,             -- speed (px/s) for max 2x stretch; higher = subtler
                    activation = "quadratic", -- "linear" | "quadratic" | "negative_quadratic"
                    window = 80,              -- ms window for speed smoothing (lower = snappier)
                },

                -- macOS-style "Shake mouse pointer to locate"
                shake = {
                    enabled = true,
                    threshold = 6.0,   -- less accidental triggers than 4.0
                    base = 3.5,        -- clear instant pop-up (macOS feel)
                    speed = 4.0,       -- grows smoothly while you keep shaking
                    influence = 0.0,   -- don't distort growth with move speed
                    limit = 6.0,       -- cap max size so it stays macOS-sized
                    timeout = 1500,    -- linger briefly after stopping (ms)
                    effects = false,   -- keep the enlarged cursor clean, no wobble
                },

                hyprcursor = {
                    enabled = true,
                    nearest = 0,       -- smooth scaling instead of pixelated fallback
                },
            },
        },
    })
end



if hl.plugin.hyprglass then
    local hg = hl.plugin.hyprglass

    hg.config({
        default_theme = "dark",
        default_preset = "liquid_glass",
        tint_color = 0xffffff18, -- RRGGBBAA: nearly clear crystal glass

        brightness = 1.0,
        contrast = 1.05,
        saturation = 1.0,
        vibrancy = 0.5,
        vibrancy_darkness = 0.2,

        dark = {
            tint_color = 0xffffff14, -- subtle cool glass rim sheen
            brightness = 0.92,
            adaptive_dim = 0.45,
        },
        light = {
            tint_color = 0xffffff24,
            brightness = 1.05,
            adaptive_boost = 0.4,
        },

        layers = { enabled = true },
    })

    -- Normal Liquid Glass preset (windows)
    hg.preset("liquid_glass", {
        glass_opacity = 0.95,
        blur_strength = 1.0,         -- light blur so refraction reads clearly

        -- Curved glass edge & refraction
        edge_thickness = 0.05,
        refraction_strength = 0.7,
        refraction_flow = 0.2,
        refraction_spread = 1.0,
        lens_distortion = 0.15,
        chromatic_aberration = 0.35,

        -- Signature glossy highlights
        specular_strength = 0.6,
        fresnel_strength = 0.65,
    })

    -- Bars / notifications / floating pills
    hg.preset("liquid_glass_ui", {
        inherits = "liquid_glass",
        blur_strength = 1.2,
        edge_thickness = 0.08,
        specular_strength = 0.65,
        fresnel_strength = 0.72,
    })

    -- Layer surfaces
    hg.layer("waybar", { preset = "liquid_glass_ui", mask_threshold = 0.05 })
    hg.layer("swaync", { preset = "liquid_glass_ui" })
    hg.layer("quickshell:bezel", { preset = "liquid_glass_ui", mask_threshold = 0.3 })
    hg.layer("debug-panel", { exclude = true })

    -- Keep existing presets available
    hg.preset("clear", {
        glass_opacity = 0.8,
        blur_strength = 0.6,
        refraction_strength = 0.8,
        chromatic_aberration = 0.4,
    })

    hg.preset("contrasted", {
        inherits = "high_contrast",
        contrast = 1.2,
        adaptive_dim = 1.5,
        dark = { tint_color = 0x141418b0 },
    })
end



if hl.plugin and hl.plugin.hymission then
    hl.config({
        plugin = {
            hymission = {
                layout_engine = "natural",       -- macOS-like layout
                workspace_strip_anchor = "left",  -- Mission Control strip at the top
                workspace_strip_force_show = 1,  -- keep strip visible in forceall too
                hide_hyprglass_during_overview = 1,

                -- Optional: flip if swipe-up/down feels reversed
                gesture_invert_vertical = 0,

                -- Optional: hover-expand like macOS
                selected_expand_scale = 1.18,
                hover_expand_scale = 1.18,

                -- Optional: makes SUPER+TAB behave like an Alt-Tab switcher
                toggle_switch_mode = 1,
                switch_toggle_auto_next = 1,
                switch_release_key = "Super_L",
            },
        },
    })
end



-- ----------------------------------------------------------------------------------------------
-- ----------------------------------------------------------------------------------------------


local vsCodeGlass = hl.window_rule({
  name    = "vscode-glass",
  match   = { class = "com.microsoft.VSCode" },
  opacity = "0.9 0.8",
})

local antigravityIdeGlass = hl.window_rule({
  name    = "antigravity-ide-glass",
  match   = { class = "antigravity-ide" },
  opacity = "0.9 0.8",
})

local antigravityGlass = hl.window_rule({
  name    = "antigravity-ide-glass",
  match   = { class = "antigravity" },
  opacity = "0.9 0.8",
})

-- local bravebrowserGlass = hl.window_rule({
--   name    = "brave-browser-glass",
--   match   = { class = "brave-browser" },
--   opacity = "0.9 0.8",
-- })


-- Toggle with a keybind
hl.bind("SUPER + G", function()
  vsCodeGlass:set_enabled(not vsCodeGlass:is_enabled())
  antigravityGlass:set_enabled(not antigravityGlass:is_enabled())
  antigravityIdeGlass:set_enabled(not antigravityIdeGlass:is_enabled())
  -- bravebrowserGlass:set_enabled(not bravebrowserGlass:is_enabled())
end)

-- ----------------------------------------------------------------------------------------------
-- ----------------------------------------------------------------------------------------------