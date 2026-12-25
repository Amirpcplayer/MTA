local infoPanel
local infoPanelTimer

local function safeText(value, fallback)
    if value == nil or value == false then
        return fallback or "Unknown"
    end
    return tostring(value)
end

function showPlayerInfo(playerName, pLevel, pReg, pSex, pID, playerFaction, skinID)
    if isElement(infoPanel) then
        destroyElement(infoPanel)
    end
    if isTimer(infoPanelTimer) then
        killTimer(infoPanelTimer)
    end

    local screenX, screenY = guiGetScreenSize()
    local windowWidth, windowHeight = 636, 377
    local windowX, windowY = (screenX - windowWidth) / 2, (screenY - windowHeight) / 2

    -- Paths below exactly match the case-sensitive filenames registered in meta.xml.
    local font1 = guiCreateFont("Files/Fonts/Font_1.ttf", 18)
    local font2 = guiCreateFont("Files/Fonts/Font_2.ttf", 20)

    local avatarID = tonumber(skinID)
    local avatarPath = "Files/Avatars/" .. tostring(avatarID) .. ".png"
    if not avatarID or not fileExists(avatarPath) then
        avatarPath = "Files/Avatars/0.png"
    end

    infoPanel = guiCreateStaticImage(windowX, windowY, windowWidth, windowHeight, "Files/Card.png", false)
    if not isElement(infoPanel) then
        outputDebugString("[ID] Could not create card image. Check Files/Card.png and meta.xml.", 1)
        return false
    end

    local playerSkin = guiCreateStaticImage(53, 145, 200, 200, avatarPath, false, infoPanel)
    if not isElement(playerSkin) then
        outputDebugString("[ID] Could not create avatar image: " .. avatarPath, 2)
    end

    local labels = {
        guiCreateLabel(50, 38, 568, 50, safeText(playerName) .. " Card ID", false, infoPanel),
        guiCreateLabel(316, 130, 280, 40, "Level: " .. safeText(pLevel), false, infoPanel),
        guiCreateLabel(316, 170, 280, 40, "Referral ID: " .. safeText(pID), false, infoPanel),
        guiCreateLabel(316, 210, 280, 40, "Faction: " .. safeText(playerFaction), false, infoPanel),
        guiCreateLabel(316, 250, 280, 40, "Gender: " .. safeText(pSex), false, infoPanel),
        guiCreateLabel(316, 290, 300, 40, "Register Date: " .. safeText(pReg), false, infoPanel)
    }

    for index, label in ipairs(labels) do
        if isElement(label) then
            guiSetFont(label, (index == 1 and font2) or font1 or "default")
            if index > 1 then
                guiLabelSetColor(label, 0, 0, 0)
            end
        end
    end
    if isElement(labels[1]) and font2 then guiSetFont(labels[1], font2) end

    infoPanelTimer = setTimer(function()
        if isElement(infoPanel) then
            destroyElement(infoPanel)
        end
        infoPanel = nil
    end, 8000, 1)
    return true
end

addEvent("showPlayerInfo", true)
addEventHandler("showPlayerInfo", root, showPlayerInfo)
