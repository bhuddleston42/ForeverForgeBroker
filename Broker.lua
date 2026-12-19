-- A standalone launcher: Forge updates can replace their own files safely.
local LDB = LibStub("LibDataBroker-1.1")

local function uiCommand()
    return SlashCmdList and SlashCmdList.FOREVERFORGEUI
end

local function openCore()
    if ForeverForge and type(ForeverForge.ToggleSettings) == "function" then
        ForeverForge.ToggleSettings()
    end
end

LDB:NewDataObject("ForeverForge", {
    type = "launcher",
    label = "ForeverForge",
    text = "ForeverForge",
    icon = [[Interface\AddOns\ForeverForge\Media\Textures\Logo]],
    OnClick = function(_, button)
        if button ~= "LeftButton" and button ~= "RightButton" then return end
        if GameTooltip then GameTooltip:Hide() end
        local command = uiCommand()
        if button == "LeftButton" and IsShiftKeyDown() and command then
            command("move")
        elseif button == "RightButton" and command then
            command("")
        else
            openCore()
        end
    end,
    OnTooltipShow = function(tooltip)
        if not tooltip.NumLines or tooltip:NumLines()==0 then tooltip:AddLine("ForeverForge") end
        local locks=ForeverForge and ForeverForge.Locks
        local frames=locks and locks.custom and locks.custom.ui
        if frames and frames.isLocked then
            local ok,locked=pcall(frames.isLocked)
            if ok and type(locked)=="boolean" then
                tooltip:AddLine(locked and "UI frames locked" or "UI frames unlocked",.55,.85,1)
            end
        end
        tooltip:AddLine("Left-click: Forge settings", 1, 1, 1)
        if uiCommand() then
            tooltip:AddLine("Right-click: ForgeUI settings", 1, 1, 1)
            tooltip:AddLine("Shift-left-click: lock/unlock UI frames", 1, 1, 1)
        end
    end,
})
