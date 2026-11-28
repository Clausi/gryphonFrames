local _, ns = ...
local L = ns.L
local Options = ns:RegisterModule("Options")

-- Options page in Blizzard's settings (Esc > Options > AddOns > GryphonFrames) with one section per
-- feature, built with own controls (Core/OptionsPanel.lua explains why). The settings stay in
-- ns.db and ns.charDb; the controls read and write them through the getters and setters of the
-- modules, so a change takes effect right away.

local category, panel

local function AddChatMessages()
    panel:AddCheckbox(L["OPTIONS_CHAT_MESSAGES"], L["OPTIONS_CHAT_MESSAGES_TOOLTIP"],
        function()
            return ns.charDb.chatMessages
        end,
        function(value)
            ns.charDb.chatMessages = value
        end)
end

-- Spell IDs, item IDs, item levels and NPC IDs in tooltips (Modules/TooltipIds.lua).
local function AddTooltipIds()
    local TooltipIds = ns.modules.TooltipIds
    panel:AddHeader(L["OPTIONS_TOOLTIPS"])
    local kinds = {
        { kind = "spell", key = "SPELL_IDS" },
        { kind = "item", key = "ITEM_IDS" },
        { kind = "itemLevel", key = "ITEM_LEVEL" },
        { kind = "npc", key = "NPC_IDS" },
    }
    for _, entry in ipairs(kinds) do
        local kind = entry.kind
        panel:AddCheckbox(L["OPTIONS_TOOLTIP_" .. entry.key], L["OPTIONS_TOOLTIP_" .. entry.key .. "_TOOLTIP"],
            function()
                return TooltipIds:IsEnabled(kind)
            end,
            function(value)
                TooltipIds:SetEnabled(kind, value)
            end)
    end
end

-- Five second rule on the player frame (Modules/PlayerPowerTicks.lua).
local function AddPowerTicks()
    local PlayerPowerTicks = ns.modules.PlayerPowerTicks
    panel:AddHeader(L["OPTIONS_PLAYER_FRAME_HEADER"])
    panel:AddCheckbox(L["OPTIONS_MANA_RULE"], L["OPTIONS_MANA_RULE_TOOLTIP"],
        function()
            return PlayerPowerTicks:IsManaEnabled()
        end,
        function(value)
            PlayerPowerTicks:SetManaEnabled(value)
        end)
end

function Options:OnInitialize()
    panel = ns.OptionsPanel.Create(ns.name)
    AddChatMessages()
    AddTooltipIds()
    AddPowerTicks()
    category = panel:Register()
end

-- "/gryphonframes options" opens the options page. Opening it from addon code is blocked in combat
-- (ADDON_ACTION_BLOCKED for OpenSettingsPanel); Esc > Options still works there.
ns:RegisterCommand("options", function()
    if InCombatLockdown() then
        ns:Print(L["OPTIONS_IN_COMBAT"])
        return
    end
    Settings.OpenToCategory(category:GetID())
end, { L["HELP_OPTIONS"] })
