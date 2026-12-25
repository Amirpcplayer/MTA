sx, sy = guiGetScreenSize()

local screenW, screenH = guiGetScreenSize()
-- Compact, centered F1 window. It scales down on smaller resolutions instead of
-- stretching into a near-fullscreen layout.
local panelW, panelH = math.min(screenW * 0.90, 1180), math.min(screenH * 0.88, 760)
local panelX, panelY = (screenW - panelW) / 2, (screenH - panelH) / 2

local colors = {
    background = tocolor(7, 8, 20, 248),
    header = tocolor(12, 12, 30, 250),
    card = tocolor(19, 20, 42, 245),
    cardHover = tocolor(34, 24, 66, 250),
    border = tocolor(102, 47, 210, 210),
    borderSoft = tocolor(82, 61, 140, 150),
    purple = tocolor(166, 93, 255, 255),
    white = tocolor(245, 242, 255, 255),
    muted = tocolor(166, 164, 190, 255),
    gold = tocolor(255, 197, 62, 255),
    green = tocolor(91, 220, 130, 255),
    blue = tocolor(92, 155, 255, 255)
}

local fontRegular = dxCreateFont("Files/IranSans.ttf", math.max(9, math.floor(screenH * 0.014))) or "default"
local fontSmall = dxCreateFont("Files/IranSans.ttf", math.max(8, math.floor(screenH * 0.011))) or "default"
local fontBold = "default-bold"

local uiTextures = {
    stat = dxCreateTexture("Imgs/UI/stat_card.png", "argb", true, "clamp"),
    statActive = dxCreateTexture("Imgs/UI/stat_card_active.png", "argb", true, "clamp"),
    shop = dxCreateTexture("Imgs/UI/shop_card.png", "argb", true, "clamp"),
    shopActive = dxCreateTexture("Imgs/UI/shop_card_active.png", "argb", true, "clamp"),
    spawn = dxCreateTexture("Imgs/UI/spawn_card.png", "argb", true, "clamp"),
    detail = dxCreateTexture("Imgs/UI/detail_strip.png", "argb", true, "clamp")
}

local function drawNineSlice(texture, x, y, w, h, sourceW, sourceH, border, color)
    if not texture then return end
    local b = math.min(border, sourceW / 3, sourceH / 3)
    local centerW, centerH = sourceW - b * 2, sourceH - b * 2
    local leftW, rightW = b, b
    local topH, bottomH = b, b

    dxDrawImageSection(x, y, leftW, topH, 0, 0, b, b, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + leftW, y, w - leftW - rightW, topH, b, 0, centerW, b, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + w - rightW, y, rightW, topH, sourceW - b, 0, b, b, texture, 0, 0, 0, color, true)

    dxDrawImageSection(x, y + topH, leftW, h - topH - bottomH, 0, b, b, centerH, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + leftW, y + topH, w - leftW - rightW, h - topH - bottomH, b, b, centerW, centerH, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + w - rightW, y + topH, rightW, h - topH - bottomH, sourceW - b, b, b, centerH, texture, 0, 0, 0, color, true)

    dxDrawImageSection(x, y + h - bottomH, leftW, bottomH, 0, sourceH - b, b, b, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + leftW, y + h - bottomH, w - leftW - rightW, bottomH, b, sourceH - b, centerW, b, texture, 0, 0, 0, color, true)
    dxDrawImageSection(x + w - rightW, y + h - bottomH, rightW, bottomH, sourceW - b, sourceH - b, b, b, texture, 0, 0, 0, color, true)
end

local f1Open = false
local f1SpamTimer
local playerStats = {}
local activeSpawn = 0
local avatarPath = ":ID/Files/Avatars/0.png"

local productItems = {
    {key = "CarSlot", image = "Imgs/VehicleSlot.png", price = "1,600 Gold", action = "CarSlot"},
    {key = "ClearFP", image = "Imgs/Clear30FP.png", price = "400 Gold", action = "ClearFP"},
    {key = "ColorName", image = "Imgs/ColorrName.png", price = "500 Gold", action = "ColorName"},
    {key = "SpeakerMonth", image = "Imgs/Speaker_1Month.png", price = "5,000 Gold", action = "SpeakerMonth"},
    {key = "SpeakerLife", image = "Imgs/Speaker_Lifetime.png", price = "35,000 Gold", action = "SpeakerYear"}
}

local spawnItems = {
    {key = "Civilian", label = "CIVILIAN", image = "Imgs/spawn_Civilian.png", id = 0},
    {key = "Faction", label = "FAC / FAM", image = "Imgs/spawn_FactionFamily.png", id = 1},
    {key = "House", label = "HOUSE", image = "Imgs/spawn_House.png", id = 2}
}

local function getLayout()
    local x, y, w, h = panelX, panelY, panelW, panelH
    local headerH = h * 0.09

    -- Top profile row: portrait on the left, six evenly sized stat cards on the right.
    local avatar = {
        x = x + w * 0.035,
        y = y + h * 0.125,
        w = w * 0.125,
        h = h * 0.205
    }
    local statsX, statsW = x + w * 0.19, w * 0.775
    local statGapX, statGapY = w * 0.012, h * 0.018
    local statW = (statsW - statGapX * 2) / 3
    local statH = h * 0.075
    local statY = y + h * 0.145

    -- One aligned information bar below the profile row.
    local details = {
        x = x + w * 0.035,
        y = y + h * 0.355,
        w = w * 0.93,
        h = h * 0.075
    }

    -- Store cards share one baseline and equal dimensions.
    local shopTitleY = y + h * 0.455
    local shopCardsY = y + h * 0.505
    local shopCardH = h * 0.185
    local shopGap = w * 0.014
    local shopCardW = (w * 0.93 - shopGap * 4) / 5
    local shopStartX = x + w * 0.035

    -- Spawn choices form a separate, balanced row near the bottom.
    local spawnTitleY = y + h * 0.735
    local spawnCardsY = y + h * 0.785
    local spawnCardH = h * 0.165
    local spawnGap = w * 0.025
    local spawnCardW = (w * 0.93 - spawnGap * 2) / 3
    local spawnStartX = x + w * 0.035

    return {
        header = {x = x, y = y, w = w, h = headerH},
        avatar = avatar,
        stats = {x = statsX, y = statY, w = statW, h = statH, gapX = statGapX, gapY = statGapY},
        details = details,
        shopTitleY = shopTitleY,
        shopCardsY = shopCardsY,
        shopCardH = shopCardH,
        shopCardW = shopCardW,
        shopGap = shopGap,
        shopStartX = shopStartX,
        spawnTitleY = spawnTitleY,
        spawnCardsY = spawnCardsY,
        spawnCardH = spawnCardH,
        spawnCardW = spawnCardW,
        spawnGap = spawnGap,
        spawnStartX = spawnStartX
    }
end

local function drawSectionTitle(title, y, iconText)
    local centerX = panelX + panelW / 2
    local width = panelW * 0.22
    dxDrawImage(centerX - width / 2, y, width, panelH * 0.052, "Imgs/UI/section_title.png", 0, 0, 0, tocolor(255,255,255,255), true)
    dxDrawText((iconText and iconText .. "   " or "") .. title, centerX - width / 2, y, centerX + width / 2, y + panelH * 0.052,
        colors.white, 1, fontBold, "center", "center", false, false, true)
end

local function getCursor()
    if not isCursorShowing() then return -1, -1 end
    local cx, cy = getCursorPosition()
    if not cx then return -1, -1 end
    return cx * screenW, cy * screenH
end

local function isHover(x, y, w, h, mx, my)
    return mx >= x and mx <= x + w and my >= y and my <= y + h
end

local function drawStatCard(x, y, w, h, label, value, accent, mx, my)
    local hover = isHover(x, y, w, h, mx, my)
    drawNineSlice(hover and uiTextures.statActive or uiTextures.stat, x, y, w, h, hover and 303 or 311, hover and 179 or 162, 34, tocolor(255,255,255,255))
    dxDrawRectangle(x, y + h * 0.20, 3, h * 0.60, accent, true)
    dxDrawText(label, x + w * 0.055, y, x + w * 0.47, y + h, colors.muted, 0.88, fontSmall, "left", "center", true, false, true)
    dxDrawText(tostring(value or "-"), x + w * 0.47, y, x + w * 0.95, y + h, colors.white, 0.94, fontRegular, "right", "center", true, false, true)
end

local function drawShopCard(item, index, layout, mx, my)
    local x = layout.shopStartX + (index - 1) * (layout.shopCardW + layout.shopGap)
    local y, w, h = layout.shopCardsY, layout.shopCardW, layout.shopCardH
    local hover = isHover(x, y, w, h, mx, my)
    drawNineSlice(hover and uiTextures.shopActive or uiTextures.shop, x, y, w, h, hover and 314 or 325, hover and 200 or 198, 34, tocolor(255,255,255,255))

    local imageW, imageH = w * 0.70, h * 0.66
    dxDrawImage(x + (w - imageW) / 2, y + h * 0.045, imageW, imageH, item.image, 0, 0, 0, tocolor(255, 255, 255, 255), true)
    dxDrawText(item.price, x + 4, y + h * 0.72, x + w - 4, y + h * 0.96, colors.gold, 0.92, fontSmall, "center", "center", true, false, true)
    return {x = x, y = y, w = w, h = h}
end

local function drawSpawnCard(item, index, layout, mx, my)
    local x = layout.spawnStartX + (index - 1) * (layout.spawnCardW + layout.spawnGap)
    local y, w, h = layout.spawnCardsY, layout.spawnCardW, layout.spawnCardH
    local selected = activeSpawn == item.id
    local hover = isHover(x, y, w, h, mx, my)
    drawNineSlice((selected or hover) and uiTextures.shopActive or uiTextures.spawn, x, y, w, h, (selected or hover) and 314 or 395, (selected or hover) and 200 or 184, 34, tocolor(255,255,255,255))

    local imageW, imageH = w * 0.90, h * 0.72
    dxDrawImage(x + (w - imageW) / 2, y + h * 0.035, imageW, imageH, item.image, 0, 0, 0, tocolor(255, 255, 255, 255), true)
    dxDrawText(item.label, x + 4, y + h * 0.73, x + w - 4, y + h * 0.98,
        selected and colors.purple or colors.white, 0.9, fontBold, "center", "center", true, false, true)
    return {x = x, y = y, w = w, h = h}
end

local function drawF1()
    if not f1Open then return end
    local layout = getLayout()
    local mx, my = getCursor()

    -- Main shell and header.
    dxDrawRectangle(0, 0, screenW, screenH, tocolor(0, 0, 0, 155), true)
    dxDrawImage(panelX, panelY, panelW, panelH, "Imgs/UI/f1_frame.png", 0, 0, 0, tocolor(255, 255, 255, 255), true)
    dxDrawImage(panelX + panelW * 0.075, panelY + layout.header.h * 0.10, panelW * 0.27, layout.header.h * 0.80, "Imgs/UI/header_strip.png", 0, 0, 0, tocolor(255,255,255,255), true)
    dxDrawText("4L", panelX + panelW * 0.025, panelY, panelX + panelW * 0.075, panelY + layout.header.h,
        colors.purple, 1.55, fontBold, "center", "center", false, false, true)
    dxDrawText("ROLEPLAY", panelX + panelW * 0.085, panelY + layout.header.h * 0.10,
        panelX + panelW * 0.30, panelY + layout.header.h * 0.58, colors.white, 1, fontBold, "left", "center", false, false, true)
    dxDrawText("PLAY  •  ROLEPLAY  •  ENJOY", panelX + panelW * 0.085, panelY + layout.header.h * 0.53,
        panelX + panelW * 0.34, panelY + layout.header.h * 0.90, colors.muted, 0.72, fontSmall, "left", "center", false, false, true)

    local closeX, closeY = panelX + panelW * 0.955, panelY + layout.header.h * 0.16
    local closeW, closeH = panelW * 0.027, layout.header.h * 0.68
    local closeHover = isHover(closeX, closeY, closeW, closeH, mx, my)
    dxDrawImage(closeX, closeY, closeW, closeH, "Imgs/UI/close_button.png", 0, 0, 0, tocolor(255,255,255,255), true)
    dxDrawText("X", closeX, closeY, closeX + closeW, closeY + closeH, colors.white, 1, fontBold, "center", "center", false, false, true)

    -- Player portrait.
    local a = layout.avatar
    dxDrawImage(a.x, a.y, a.w, a.h, avatarPath, 0, 0, 0, tocolor(255, 255, 255, 255), true)
    dxDrawImage(a.x - 3, a.y - 3, a.w + 6, a.h + 6, "Imgs/UI/avatar_frame.png", 0, 0, 0, tocolor(255,255,255,255), true)

    -- Account stats: three compact columns, two rows.
    local statData = {
        {"NAME", playerStats[1] or getPlayerName(localPlayer), colors.purple},
        {"MONEY", playerStats[2] or "-", colors.green},
        {"BANK-MONEY", playerStats[3] or "-", colors.blue},
        {"REFERRAL", playerStats[4] or "-", colors.purple},
        {"LEVEL", playerStats[5] or "-", colors.gold},
        {"GOLD", playerStats[6] or "-", colors.gold}
    }
    for i, item in ipairs(statData) do
        local row, col = math.floor((i - 1) / 3), (i - 1) % 3
        local x = layout.stats.x + col * (layout.stats.w + layout.stats.gapX)
        local y = layout.stats.y + row * (layout.stats.h + layout.stats.gapY)
        drawStatCard(x, y, layout.stats.w, layout.stats.h, item[1], item[2], item[3], mx, my)
    end

    -- Compact secondary information strip.
    local d = layout.details
    drawNineSlice(uiTextures.detail, d.x, d.y, d.w, d.h, 517, 223, 38, tocolor(255,255,255,255))
    local detailData = {
        {"MEMBERSHIP", playerStats[7] or "-", 0.20},
        {"RESPECT", playerStats[8] or "-", 0.15},
        {"PHONE", playerStats[9] or "-", 0.23},
        {"WARNS", playerStats[10] or "-", 0.15},
        {"CAR SLOT", playerStats[11] or "-", 0.17}
    }
    local total = 0
    for _, v in ipairs(detailData) do total = total + v[3] end
    local currentX = d.x + d.w * 0.015
    for _, item in ipairs(detailData) do
        local itemW = d.w * item[3] / total
        dxDrawText(item[1], currentX, d.y, currentX + itemW * 0.48, d.y + d.h, colors.muted, 0.76, fontSmall, "left", "center", true, false, true)
        dxDrawText(tostring(item[2]), currentX + itemW * 0.47, d.y, currentX + itemW * 0.96, d.y + d.h, colors.white, 0.82, fontSmall, "right", "center", true, false, true)
        currentX = currentX + itemW
        if item ~= detailData[#detailData] then
            dxDrawRectangle(currentX, d.y + d.h * 0.22, 1, d.h * 0.56, colors.borderSoft, true)
        end
    end

    drawSectionTitle("SHOP", layout.shopTitleY, "$")
    for i, item in ipairs(productItems) do
        drawShopCard(item, i, layout, mx, my)
    end

    drawSectionTitle("SPAWN", layout.spawnTitleY, "◆")
    for i, item in ipairs(spawnItems) do
        drawSpawnCard(item, i, layout, mx, my)
    end
end
addEventHandler("onClientRender", root, drawF1)

local function updateAvatar()
    local skinID = tonumber(getElementModel(localPlayer)) or 0
    local path = ":ID/Files/Avatars/" .. tostring(skinID) .. ".png"
    avatarPath = fileExists(path) and path or ":ID/Files/Avatars/0.png"
end

local function closeF1()
    if not f1Open then return end
    f1Open = false
    showCursor(false)
    setElementData(localPlayer, "disAll", false)
    showChat(true)
    setPlayerHudComponentVisible("radar", true)
end

local function openF1()
    if f1Open then return end
    f1Open = true
    updateAvatar()
    showCursor(true)
    triggerServerEvent("requestDataFromServer", localPlayer, localPlayer)
    setElementData(localPlayer, "disAll", true)
    showChat(false)
    setPlayerHudComponentVisible("radar", false)
end

addEvent("SendDataToClientForStats", true)
addEventHandler("SendDataToClientForStats", localPlayer, function(thePlayer, stats)
    local data = stats and stats[thePlayer]
    if not data then return end
    for i = 1, 11 do playerStats[i] = data[i] end
    updateAvatar()
end)

addEvent("F1SetSpawn", true)
addEventHandler("F1SetSpawn", root, function(id)
    activeSpawn = tonumber(id) or 0
end)

addEvent("onColorPickerOK2", true)
addEventHandler("onColorPickerOK2", root, function(element, hex)
    triggerServerEvent("setColorName", localPlayer, localPlayer, hex)
end)

local function clickShopItem(item)
    if item.action == "ColorName" then
        triggerServerEvent("ColorName", localPlayer, localPlayer)
        exports["[4L]Cpicker2"]:openPicker(localPlayer, "#ffffff", "Change Color Name")
    else
        triggerServerEvent(item.action, localPlayer, localPlayer)
    end
end

addEventHandler("onClientClick", root, function(button, state, cursorX, cursorY)
    if not f1Open or button ~= "left" or state ~= "down" then return end
    if not cursorX or not cursorY then return end

    local mx, my = cursorX * screenW, cursorY * screenH
    local layout = getLayout()
    local closeX, closeY = panelX + panelW * 0.955, panelY + layout.header.h * 0.16
    local closeW, closeH = panelW * 0.027, layout.header.h * 0.68
    if isHover(closeX, closeY, closeW, closeH, mx, my) then
        closeF1()
        return
    end

    for i, item in ipairs(productItems) do
        local x = layout.shopStartX + (i - 1) * (layout.shopCardW + layout.shopGap)
        if isHover(x, layout.shopCardsY, layout.shopCardW, layout.shopCardH, mx, my) then
            clickShopItem(item)
            return
        end
    end

    for i, item in ipairs(spawnItems) do
        local x = layout.spawnStartX + (i - 1) * (layout.spawnCardW + layout.spawnGap)
        if isHover(x, layout.spawnCardsY, layout.spawnCardW, layout.spawnCardH, mx, my) then
            triggerServerEvent(item.key, localPlayer, localPlayer)
            closeF1()
            return
        end
    end
end)

bindKey("F1", "down", function()
    if isTimer(f1SpamTimer) then return end
    f1SpamTimer = setTimer(function() f1SpamTimer = nil end, 350, 1)
    if f1Open then closeF1() else openF1() end
end)

bindKey("escape", "down", function()
    if f1Open then
        closeF1()
        cancelEvent()
    end
end)

addEventHandler("onClientResourceStop", resourceRoot, function()
    if f1Open then
        showCursor(false)
        showChat(true)
        setPlayerHudComponentVisible("radar", true)
        setElementData(localPlayer, "disAll", false)
    end
    if isElement(fontRegular) then destroyElement(fontRegular) end
    if isElement(fontSmall) then destroyElement(fontSmall) end
end)
