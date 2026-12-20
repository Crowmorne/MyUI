local _, ns = ...

-- All UI settings live here. Edit values, then /reload in game.
--
-- Keys are the global names of Blizzard's frames (use /fstack in game to find them).
-- Positions of frames that Edit Mode manages are written into the addon's Edit Mode layout.
-- point = { point, relativeTo, relativePoint, x, y }  -- same arguments as Frame:SetPoint
-- rows, icons = Edit Mode's "Rows" and "# of Icons" of an action bar (bar 1 always has 12 icons)
ns.config = {
    -- Distance of the lowest bag window from the bottom of the screen (Blizzard's default: 85)
    bagsOffsetY = 200,

    frames = {
        -- Status bars (experience, reputation, ...), then action bars 1 and 2 stacked on top, bar 3 beside them
        MainStatusTrackingBarContainer = {
            point = { "BOTTOM", "UIParent", "BOTTOM", 0, 0 },
            scale = 0.9,
        },
        SecondaryStatusTrackingBarContainer = {
            point = { "BOTTOM", "MainStatusTrackingBarContainer", "TOP", 0, 0 },
            scale = 0.9,
        },
        -- Core keys as a block of 6 x 3: bar 1 holds the plain and Shift rows, bar 2 the Ctrl row
        MainActionBar = {
            -- Right edge half the gap to bar 3 left of the middle: both blocks are 6 wide, so the pair is centered
            point = { "BOTTOMRIGHT", "SecondaryStatusTrackingBarContainer", "TOP", -5, 0 },
            rows = 2,
        },
        MultiBarBottomLeft = {
            point = { "BOTTOM", "MainActionBar", "TOP", 0, 0 },
            icons = 6,
        },
        -- 5 to 0 as a block of 6 x 2 right of the core block, bottoms aligned: plain and Shift rows
        MultiBarBottomRight = {
            -- gap to the core block; bar 1's offset is half of it
            point = { "BOTTOMLEFT", "MainActionBar", "BOTTOMRIGHT", 10, 0 },
            rows = 2,
        },

        -- Cast bar above the action bars
        PlayerCastingBarFrame = {
            -- spacing of 25 to account for the spell name that shows up below the bar
            point = { "CENTER", "UIParent", "CENTER", 0, -170 },
        },

        -- Swing timers at the top of the screen, main hand first, the others below it
        SwingTimerMainHandFrame = {
            point = { "TOP", "UIParent", "TOP", 0, -20 },
        },
        SwingTimerOffHandFrame = {
            point = { "TOP", "SwingTimerMainHandFrame", "BOTTOM", 0, -4 },
        },
        SwingTimerRangedFrame = {
            point = { "TOP", "SwingTimerOffHandFrame", "BOTTOM", 0, -4 },
        },

        -- Popups like "You received" and achievements, stacking upwards from here.
        -- While loot rolls are open, Blizzard stacks them on top of the rolls instead.
        AlertFrame = {
            point = { "BOTTOM", "UIParent", "CENTER", 0, 150 },
        },

        -- Loot rolls in the middle of the screen, stacking upwards
        GroupLootContainer = {
            point = { "BOTTOM", "UIParent", "CENTER", 0, -140 },
        },

        -- Stance bar in the bottom left corner, exit vehicle button on top of it
        StanceBar = {
            point = { "BOTTOMLEFT", "UIParent", "BOTTOMLEFT", 0, 0 },
        },
        MainMenuBarVehicleLeaveButton = {
            point = { "BOTTOMLEFT", "StanceBar", "TOPLEFT", 0, 0 },
        },

        -- Chat window above the player frame
        ChatFrame1 = {
            point = { "BOTTOMLEFT", "UIParent", "BOTTOMLEFT", 32, 80 },
        },

        -- Menu buttons (character, spellbook, ...)
        MicroMenuContainer = {
            point = { "BOTTOMRIGHT", "UIParent", "BOTTOMRIGHT", 0, 0 },
        },

        -- Player and target on top of action bar 3, each sticking out by half its width (110)
        -- past the bar's edge, so pet and target of target fit in below them, next to the bar
        PlayerFrame = {
            point = { "RIGHT", "UIParent", "CENTER", -150, -150 },
            scale = 1.2,
        },
        TargetFrame = {
            point = { "LEFT", "UIParent", "CENTER", 150, -150 },
            scale = 1.2,
        },
        TargetFrameToT = {
            point = { "TOPRIGHT", "TargetFrame", "BOTTOMRIGHT", 0, -8 },
        },
        -- Target of target of target has no Blizzard frame, so this is the custom frame itself
        MyUITargetFrameToToT = {
            point = { "TOPRIGHT", "MyUITargetFrameToT", "BOTTOMRIGHT", 0, -8 },
        },
        FocusFrame = {
            point = { "BOTTOMRIGHT", "PlayerFrame", "TOPRIGHT", 0, 8 },
            scale = 1.0,
        },
        PetFrame = {
            point = { "TOPLEFT", "PlayerFrame", "BOTTOMLEFT", 0, -8 },
            scale = 1.0,
        },

        -- Cooldown manager
        BuffBarCooldownViewer = {
            point = { "CENTER", "UIParent", "CENTER", 400, -60 },
        },
        BuffIconCooldownViewer = {
            point = { "CENTER", "UIParent", "CENTER", -300, 60 },
        },
        EssentialCooldownViewer = {
            point = { "BOTTOMLEFT", "UtilityCooldownViewer", "TOPLEFT", 0, 10 },
        },
        UtilityCooldownViewer = {
            -- just above the custom player frame's top left corner
            point = { "BOTTOMLEFT", "UIParent", "CENTER", -440, -140 },
        },
    },
}
