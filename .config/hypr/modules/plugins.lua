-- ----------------------------------------------------------------------------------------------
-- PLUGINS
-- https://wiki.hypr.land/Plugins/Using-Plugins/
-- ----------------------------------------------------------------------------------------------
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

if hl.plugin.dynamic_cursors then
    hl.config({
        plugin = {
            dynamic_cursors = {
                enabled = true,
                mode = "none",
                shake = {
                    enabled = true,
                    threshold = 4.0,
                    base = 1.0,
                    speed = 2.0,
                    influence = 0.0,
                    limit = 0.0,
                    timeout = 100,
                    effects = false,
                },
                hyprcursor = {
                    enabled = true,
                    nearest = 1,
                },
            },
        },
    })
end

if hl.plugin.hyprglass then
    local hg = hl.plugin.hyprglass

    hg.config({
        default_theme = "dark",
        default_preset = "mac_dark",
        tint_color = 0x1c1c1e75, -- RRGGBBAA: neutral macOS charcoal

        brightness = 0.85,
        contrast = 1.05,
        saturation = 0.9,
        vibrancy = 0.35,
        vibrancy_darkness = 0.4,

        dark = {
            tint_color = 0x1c1c1e75,
            brightness = 0.78,
            adaptive_dim = 0.6,
        },
        light = {
            adaptive_boost = 0.5,
        },

        layers = { enabled = true },
    })

    -- Main macOS dark glass preset
    hg.preset("mac_dark", {
        glass_opacity = 0.85,
        blur_strength = 2.4,         -- smooth frosted glass (value * 12px)
        refraction_strength = 0.25,  -- subtle edge bending
        chromatic_aberration = 0.1,  -- minimal color fringing
        lens_distortion = 0.08,
        specular_strength = 0.25,    -- soft top-edge sheen
        fresnel_strength = 0.35,     -- crisp glass border glow
        dark = {
            tint_color = 0x1c1c1e75,
            brightness = 0.75,
            contrast = 1.08,
            saturation = 0.9,
        },
    })

    -- Slightly heavier frosted look for bars/notifications
    hg.preset("mac_dark_ui", {
        inherits = "mac_dark",
        glass_opacity = 0.9,
        blur_strength = 2.8,
        refraction_strength = 0.15,
        chromatic_aberration = 0.05,
        dark = {
            tint_color = 0x1a1a1c88,
            brightness = 0.7,
        },
    })

    -- Layer surfaces
    hg.layer("waybar", { preset = "mac_dark_ui", mask_threshold = 0.05 })
    hg.layer("swaync", { preset = "mac_dark_ui" })
    hg.layer("quickshell:bezel", { preset = "mac_dark_ui", mask_threshold = 0.3 })
    hg.layer("debug-panel", { exclude = true })

    -- Keep your existing presets available if you reference them elsewhere
    hg.preset("clear", {
        glass_opacity = 0.8,
        blur_strength = 1.5,
        dark = {
            tint_color = 0x1c1c1e45,
            brightness = 0.72,
        },
        light = { brightness = 1.2 },
    })

    hg.preset("contrasted", {
        inherits = "high_contrast",
        contrast = 1.2,
        adaptive_dim = 1.5,
        dark = { tint_color = 0x141418b0 },
    })
end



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