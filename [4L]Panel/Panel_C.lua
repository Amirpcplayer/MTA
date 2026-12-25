sx, sy = guiGetScreenSize()

local panelX, panelY = sx * 0.08, sy * 0.08
local panelW, panelH = sx * 0.84, sy * 0.84
Status = guiCreateStaticImage(panelX, panelY, panelW, panelH, "Imgs/bg.png", false)
guiSetAlpha(Status, 1)

local function makeFont(size)
    return guiCreateFont("Files/IranSans.ttf", size) or "default"
end

local titleFont = makeFont(20)
local statFont = makeFont(13)
local detailFont = makeFont(11)
local headingFont = makeFont(17)

local function createLabel(x, y, w, h, value, font, color, parent)
    local label = guiCreateLabel(x, y, w, h, value, true, parent or Status)
    guiSetFont(label, font)
    guiLabelSetColor(label, color[1], color[2], color[3])
    guiLabelSetVerticalAlign(label, "center")
    guiLabelSetHorizontalAlign(label, "left", false)
    return label
end

local function playClick()
    local sound = playSound("Sounds/Click.mp3", false)
    if sound then setSoundVolume(sound, 0.75) end
end

-- Character portrait on the left; the ID resource supplies numbered skin portraits.
local StatsAvatar = guiCreateStaticImage(0.055, 0.105, 0.155, 0.265, ":ID/Files/Avatars/0.png", true, Status)
local StatsAvatarFrame = guiCreateStaticImage(0.055, 0.105, 0.155, 0.265, "Imgs/avatar_overlay.png", true, Status)
guiSetAlpha(StatsAvatar, 1)
guiSetAlpha(StatsAvatarFrame, 1)

-- Two rows of three account stats, placed to the right of the portrait.
local statLabels = {}
local statFields = {
    {"Name", 1}, {"Money", 2}, {"Bank-Money", 3},
    {"Referral", 4}, {"Level", 5}, {"Gold", 6}
}
local statXs = {0.255, 0.495, 0.735}
local statYs = {0.145, 0.265}
for index, item in ipairs(statFields) do
    local row = math.floor((index - 1) / 3) + 1
    local col = ((index - 1) % 3) + 1
    statLabels[item[2]] = createLabel(statXs[col], statYs[row], 0.22, 0.075,
        item[1] .. " : -", statFont, {235, 238, 248})
end

-- Additional account details in one horizontal row below the portrait.
local detailFields = {
    {"Member Ship", 7}, {"Respect", 8}, {"Phone-Number", 9},
    {"Warns", 10}, {"Car Slot", 11}
}
local detailXs = {0.045, 0.235, 0.425, 0.615, 0.805}
local detailLabels = {}
for index, item in ipairs(detailFields) do
    detailLabels[item[2]] = createLabel(detailXs[index], 0.405, 0.17, 0.055,
        item[1] .. " : -", detailFont, {190, 202, 222})
end

local shopTitle = createLabel(0.35, 0.485, 0.30, 0.045, "SHOP", headingFont, {90, 190, 255})
guiLabelSetHorizontalAlign(shopTitle, "center", true)

-- Five shop products in a single centered row.
local productWidth = 0.14
local productHeight = productWidth * panelW / ((115 / 79) * panelH)
local productY = 0.535
local productXs = {0.045, 0.235, 0.425, 0.615, 0.805}
local products = {}
products.CarSlot = guiCreateStaticImage(productXs[1], productY, productWidth, productHeight, "Imgs/VehicleSlot.png", true, Status)
products.ClearFP = guiCreateStaticImage(productXs[2], productY, productWidth, productHeight, "Imgs/Clear30FP.png", true, Status)
products.ColorName = guiCreateStaticImage(productXs[3], productY, productWidth, productHeight, "Imgs/ColorrName.png", true, Status)
products.SpeakerMonth = guiCreateStaticImage(productXs[4], productY, productWidth, productHeight, "Imgs/Speaker_1Month.png", true, Status)
products.SpeakerLife = guiCreateStaticImage(productXs[5], productY, productWidth, productHeight, "Imgs/Speaker_Lifetime.png", true, Status)

local spawnTitle = createLabel(0.35, 0.685, 0.30, 0.045, "SPAWN", headingFont, {90, 190, 255})
guiLabelSetHorizontalAlign(spawnTitle, "center", true)

-- Spawn choices sit beneath SHOP; the remaining lower area is intentionally clear.
local spawnWidth = 0.15
local spawnHeight = spawnWidth * panelW / ((97 / 79) * panelH)
local spawnY = 0.735
local spawnXs = {0.20, 0.425, 0.65}
local Civilian = guiCreateStaticImage(spawnXs[1], spawnY, spawnWidth, spawnHeight, "Imgs/spawn_Civilian.png", true, Status)
local Faction = guiCreateStaticImage(spawnXs[2], spawnY, spawnWidth, spawnHeight, "Imgs/spawn_FactionFamily.png", true, Status)
local House = guiCreateStaticImage(spawnXs[3], spawnY, spawnWidth, spawnHeight, "Imgs/spawn_House.png", true, Status)
local SpawnActiveCivilian = guiCreateStaticImage(spawnXs[1], spawnY, spawnWidth, spawnHeight, "Imgs/spawnactive.png", true, Status)
local SpawnActiveFaction = guiCreateStaticImage(spawnXs[2], spawnY, spawnWidth, spawnHeight, "Imgs/spawnactive.png", true, Status)
local SpawnActiveHouse = guiCreateStaticImage(spawnXs[3], spawnY, spawnWidth, spawnHeight, "Imgs/spawnactive.png", true, Status)
guiSetProperty(SpawnActiveCivilian, "Visible", "False")
guiSetProperty(SpawnActiveFaction, "Visible", "False")
guiSetProperty(SpawnActiveHouse, "Visible", "False")

local function setActiveSpawn(id)
    id = tonumber(id) or -1
    guiSetProperty(SpawnActiveCivilian, "Visible", id == 0 and "True" or "False")
    guiSetProperty(SpawnActiveFaction, "Visible", id == 1 and "True" or "False")
    guiSetProperty(SpawnActiveHouse, "Visible", id == 2 and "True" or "False")
end
addEvent("F1SetSpawn", true)
addEventHandler("F1SetSpawn", root, setActiveSpawn)

local function updateAvatar()
    if not isElement(StatsAvatar) then return end
    local skinID = tonumber(getElementModel(localPlayer)) or 0
    local skinPath = ":ID/Files/Avatars/" .. tostring(skinID) .. ".png"
    if not fileExists(skinPath) then skinPath = ":ID/Files/Avatars/0.png" end
    guiStaticImageLoadImage(StatsAvatar, skinPath)
end

local function setStat(index, label, value)
    if isElement(statLabels[index]) then
        guiSetText(statLabels[index], label .. " : " .. tostring(value == nil and "-" or value))
    end
end

local function setDetail(index, label, value)
    if isElement(detailLabels[index]) then
        guiSetText(detailLabels[index], label .. " : " .. tostring(value == nil and "-" or value))
    end
end

addEvent("SendDataToClientForStats", true)
addEventHandler("SendDataToClientForStats", localPlayer, function(thePlayer, stats)
    updateAvatar()
    local data = stats and stats[thePlayer]
    if not data then return end

    setStat(1, "Name", data[1])
    setStat(2, "Money", data[2])
    setStat(3, "Bank-Money", data[3])
    setStat(4, "Referral", data[4])
    setStat(5, "Level", data[5])
    setStat(6, "Gold", data[6])

    setDetail(7, "Member Ship", data[7])
    setDetail(8, "Respect", data[8])
    setDetail(9, "Phone-Number", data[9])
    setDetail(10, "Warns", data[10])
    setDetail(11, "Car Slot", data[11])
end)

local function isProduct(element)
    for _, product in pairs(products) do
        if element == product then return true end
    end
    return false
end

addEventHandler("onClientMouseEnter", root, function()
    if isProduct(source) or source == Civilian or source == Faction or source == House then
        guiSetAlpha(source, 0.72)
        playClick()
    end
end)
addEventHandler("onClientMouseLeave", root, function()
    if isProduct(source) or source == Civilian or source == Faction or source == House then
        guiSetAlpha(source, 1)
    end
end)

addEventHandler("onColorPickerOK2", root, function(element, hex)
    triggerServerEvent("setColorName", localPlayer, localPlayer, hex)
end)

addEventHandler("onClientGUIClick", root, function()
    if source == products.CarSlot then
        triggerServerEvent("CarSlot", localPlayer, localPlayer)
    elseif source == products.ClearFP then
        triggerServerEvent("ClearFP", localPlayer, localPlayer)
    elseif source == products.ColorName then
        triggerServerEvent("ColorName", localPlayer, localPlayer)
        exports["[4L]Cpicker2"]:openPicker(localPlayer, "#ffffff", "Change Color Name")
    elseif source == products.SpeakerMonth then
        triggerServerEvent("SpeakerMonth", localPlayer, localPlayer)
    elseif source == products.SpeakerLife then
        triggerServerEvent("SpeakerYear", localPlayer, localPlayer)
    elseif source == Civilian then
        triggerServerEvent("Civilian", localPlayer, localPlayer)
        guiSetVisible(Status, false)
        showCursor(false)
    elseif source == Faction then
        triggerServerEvent("Faction", localPlayer, localPlayer)
        guiSetVisible(Status, false)
        showCursor(false)
    elseif source == House then
        triggerServerEvent("House", localPlayer, localPlayer)
        guiSetVisible(Status, false)
        showCursor(false)
    end
end)

local f1Open = false
local f1SpamTimer

local function closeF1()
    f1Open = false
    guiSetVisible(Status, false)
    showCursor(false)
    setElementData(localPlayer, "disAll", false)
    showChat(true)
    setPlayerHudComponentVisible("radar", true)
end

bindKey("F1", "down", function()
    if isTimer(f1SpamTimer) then return end
    f1SpamTimer = setTimer(function() f1SpamTimer = nil end, 350, 1)
    if f1Open then
        closeF1()
        return
    end

    f1Open = true
    guiSetVisible(Status, true)
    showCursor(true)
    triggerServerEvent("requestDataFromServer", localPlayer, localPlayer)
    setElementData(localPlayer, "disAll", true)
    showChat(false)
    setPlayerHudComponentVisible("radar", false)
end)

bindKey("escape", "down", function()
    if f1Open then
        closeF1()
        cancelEvent()
    end
end)

guiSetVisible(Status, false)
