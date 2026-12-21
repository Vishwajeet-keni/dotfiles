--  ___                   _
-- |_ _|_ __  _ __  _   _| |_ ___
--  | || '_ \| '_ \| | | | __/ __|
--  | || | | | |_) | |_| | |_\__ \
-- |___|_| |_| .__/ \__,_|\__|___/
--           |_|
-- ==============================================================================================
-- https://wiki.hypr.land/Configuring/Basics/Variables/#input
-- ==============================================================================================

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

if hl.plugin and hl.plugin.hymission then
    -- 3-finger horizontal workspace swipe (overview-aware)
    hl.plugin.hymission.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

    -- 3-finger vertical continuous Mission Control (swipe up/down to open & close)
    hl.plugin.hymission.gesture({
        fingers = 3,
        direction = "vertical",
        action = "toggle",
        args = "forceall",
    })
else
    -- Fallback while hymission isn't loaded yet
    hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
end

hl.gesture({ fingers = 4, direction = "down", action = "close" })

hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })

-- ----------------------------------------------------------------------------------------------
-- ----------------------------------------------------------------------------------------------