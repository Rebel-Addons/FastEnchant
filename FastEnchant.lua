local frame = CreateFrame("Frame")
frame:RegisterEvent("REPLACE_ENCHANT")
frame:RegisterEvent("ADDON_LOADED")

local slotMap = {
    { keyword = "Bracer",    slot = 9 },
    { keyword = "Boots",     slot = 8 },
    { keyword = "Gloves",    slot = 10 },
    { keyword = "Cloak",     slot = 15 },
    { keyword = "Chest",     slot = 5 },
    { keyword = "Weapon",    slot = 16 },
    { keyword = "2H Weapon", slot = 16 },
    { keyword = "Shield",    slot = 17 },
}

local function GetTargetSlot(recipeName)
    if not recipeName then return nil end
    for _, entry in ipairs(slotMap) do
        if string.find(recipeName, entry.keyword) then
            return entry.slot
        end
    end
    return nil
end

local function CreateAutoEnchantButton()
    local btn = CreateFrame("Button", "FastEnchantAutoBtn", TradeSkillFrame, "UIPanelButtonTemplate")
    btn:SetSize(95, 22)
    btn:SetPoint("RIGHT", TradeSkillCreateButton, "LEFT", -4, 0)
    btn:SetText("Auto Enchant")

    btn:SetScript("OnClick", function()
        local index = GetTradeSkillSelectionIndex()
        if index and index > 0 then
            local recipeName = GetTradeSkillInfo(index)
            local slot = GetTargetSlot(recipeName)
            if slot then
                DoTradeSkill(index)
                UseInventoryItem(slot)
            end
        end
    end)

    TradeSkillFrame:HookScript("OnShow", function()
        if GetTradeSkillLine() == "Enchanting" then
            btn:Show()
        else
            btn:Hide()
        end
    end)
end

frame:SetScript("OnEvent", function(self, event, arg1)
    if event == "REPLACE_ENCHANT" then
        ReplaceEnchant()
        StaticPopup_Hide("REPLACE_ENCHANT")
    elseif event == "ADDON_LOADED" and arg1 == "Blizzard_TradeSkillUI" then
        CreateAutoEnchantButton()
    end
end)
