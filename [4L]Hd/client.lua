local screenW, screenH = guiGetScreenSize()

local hdPanelOpen = false
local hdStates = {
    road = false,
    water = false,
    sky = false,
    weapon = false
}

local hdOptions = {
    { key = "road", title = "WORLD / ROAD", xml = "HD1", offImage = "Data/World_0.png", onImage = "Data/World_1.png" },
    { key = "water", title = "WATER",       xml = "HD2", offImage = "Data/Water_0.png", onImage = "Data/Water_1.png" },
    { key = "sky", title = "SKY",           xml = "HD3", offImage = "Data/Sky_0.png",   onImage = "Data/Sky_1.png" },
    { key = "weapon", title = "WEAPON",     xml = "HD4", offImage = "Data/Weapon_0.png",onImage = "Data/Weapon_1.png" }
}

local function getPanelLayout()
    local scale = math.min(screenW / 900, screenH / 650, 1)
    local panelW, panelH = 760 * scale, 340 * scale
    local panelX, panelY = (screenW - panelW) / 2, (screenH - panelH) / 2
    local margin, gap = 24 * scale, 12 * scale
    local cardW = (panelW - margin * 2 - gap * 3) / 4
    local cardY, cardH = panelY + 105 * scale, 166 * scale
    return {
        scale = scale, x = panelX, y = panelY, w = panelW, h = panelH,
        cardX = panelX + margin, cardY = cardY, cardW = cardW,
        cardH = cardH, gap = gap, closeY = panelY + panelH - 52 * scale
    }
end

local function readHDStates()
    local xml = xmlLoadFile("HD.xml")
    if not xml then
        xml = xmlCreateFile("HD.xml", "HDSys")
    end
    if not xml then return end

    for _, option in ipairs(hdOptions) do
        local node = xmlFindChild(xml, option.xml, 0)
        if not node then
            node = xmlCreateChild(xml, option.xml)
        end
        hdStates[option.key] = node and xmlNodeGetValue(node) == "1" or false
    end

    xmlSaveFile(xml)
    xmlUnloadFile(xml)
end

local function saveHDStates()
    local xml = xmlLoadFile("HD.xml")
    if not xml then
        xml = xmlCreateFile("HD.xml", "HDSys")
    end
    if not xml then return end

    for _, option in ipairs(hdOptions) do
        local node = xmlFindChild(xml, option.xml, 0)
        if not node then
            node = xmlCreateChild(xml, option.xml)
        end
        if node then
            xmlNodeSetValue(node, hdStates[option.key] and "1" or "")
        end
    end

    xmlSaveFile(xml)
    xmlUnloadFile(xml)
end

local function applyHDOption(key, enabled)
    if key == "road" then
        hdroad(enabled)
    elseif key == "water" then
        hdwater(enabled)
    elseif key == "sky" then
        if enabled then startDynamicSky() else stopDynamicSky() end
    elseif key == "weapon" then
        hdGun(enabled)
    end
end

local function toggleHDOption(key)
    hdStates[key] = not hdStates[key]
    applyHDOption(key, hdStates[key])
    saveHDStates()
end

local function isMouseInPosition(x, y, width, height)
    if not isCursorShowing() then return false end
    local cx, cy = getCursorPosition()
    if not cx or not cy then return false end
    local mx, my = cx * screenW, cy * screenH
    return mx >= x and mx <= x + width and my >= y and my <= y + height
end

addCommandHandler("hd", function()
    if not hdPanelOpen then
        readHDStates()
    end
    hdPanelOpen = not hdPanelOpen
    showCursor(hdPanelOpen)
end)

addEventHandler("onClientRender", root, function()
    if not hdPanelOpen then return end

    local p = getPanelLayout()
    local s = p.scale

    dxDrawRectangle(p.x, p.y, p.w, p.h, tocolor(10, 14, 22, 245))
    dxDrawRectangle(p.x, p.y, p.w, 4 * s, tocolor(55, 160, 255, 255))
    dxDrawText("HD SETTINGS", p.x + 24 * s, p.y + 17 * s, p.x + p.w - 24 * s, p.y + 48 * s,
        tocolor(245, 248, 255, 255), 1.25 * s, "default-bold", "left", "center")
    dxDrawText("Choose the visual effects you want to enable", p.x + 24 * s, p.y + 51 * s,
        p.x + p.w - 24 * s, p.y + 76 * s, tocolor(155, 168, 185, 255),
        0.88 * s, "default", "left", "center")

    for i, option in ipairs(hdOptions) do
        local x = p.cardX + (i - 1) * (p.cardW + p.gap)
        local y, w, h = p.cardY, p.cardW, p.cardH
        local hovered = isMouseInPosition(x, y, w, h)
        local enabled = hdStates[option.key]

        dxDrawRectangle(x, y, w, h, hovered and tocolor(35, 48, 66, 255) or tocolor(23, 31, 44, 255))
        dxDrawRectangle(x, y, w, 3 * s, enabled and tocolor(55, 190, 125, 255) or tocolor(83, 98, 119, 255))
        dxDrawImage(x + (w - 62 * s) / 2, y + 20 * s, 62 * s, 62 * s,
            enabled and option.onImage or option.offImage)

        dxDrawText(option.title, x + 5 * s, y + 91 * s, x + w - 5 * s, y + 116 * s,
            tocolor(235, 240, 248, 255), 0.9 * s, "default-bold", "center", "center")

        local statusText = enabled and "ENABLED" or "DISABLED"
        local statusColor = enabled and tocolor(75, 220, 150, 255) or tocolor(165, 175, 190, 255)
        dxDrawRectangle(x + 18 * s, y + 128 * s, w - 36 * s, 25 * s,
            enabled and tocolor(25, 75, 58, 230) or tocolor(43, 51, 64, 230))
        dxDrawText(statusText, x + 18 * s, y + 128 * s, x + w - 18 * s, y + 153 * s,
            statusColor, 0.82 * s, "default-bold", "center", "center")
    end

    local closeW, closeH = 150 * s, 34 * s
    local closeX = p.x + (p.w - closeW) / 2
    local closeY = p.closeY
    local closeHover = isMouseInPosition(closeX, closeY, closeW, closeH)
    dxDrawRectangle(closeX, closeY, closeW, closeH,
        closeHover and tocolor(48, 126, 205, 255) or tocolor(34, 91, 150, 255))
    dxDrawText("SAVE & CLOSE", closeX, closeY, closeX + closeW, closeY + closeH,
        tocolor(255, 255, 255, 255), 0.9 * s, "default-bold", "center", "center")
end)

addEventHandler("onClientClick", root, function(button, state, absoluteX, absoluteY)
    if not hdPanelOpen or button ~= "left" or state ~= "down" then return end

    local p = getPanelLayout()
    local s = p.scale

    for i, option in ipairs(hdOptions) do
        local x = p.cardX + (i - 1) * (p.cardW + p.gap)
        if absoluteX >= x and absoluteX <= x + p.cardW
            and absoluteY >= p.cardY and absoluteY <= p.cardY + p.cardH then
            toggleHDOption(option.key)
            return
        end
    end

    local closeW, closeH = 150 * s, 34 * s
    local closeX, closeY = p.x + (p.w - closeW) / 2, p.closeY
    if absoluteX >= closeX and absoluteX <= closeX + closeW
        and absoluteY >= closeY and absoluteY <= closeY + closeH then
        hdPanelOpen = false
        showCursor(false)
    end
end)

function LoadRoadF()
    hdroad(true)
end
addEvent("LoadRoad", true)
addEventHandler("LoadRoad", root, LoadRoadF)

function LoadWaterF()
    hdwater(true)
end
addEvent("LoadWater", true)
addEventHandler("LoadWater", root, LoadWaterF)

function LoadSkyF()
    startDynamicSky()
end
addEvent("LoadSky", true)
addEventHandler("LoadSky", root, LoadSkyF)

function LoadWeaponF()
    hdGun(true)
end
addEvent("LoadWeapon", true)
addEventHandler("LoadWeapon", root, LoadWeaponF)

function LoadHD()
    local xml = xmlLoadFile("HD.xml")
    if not xml then
        xml = xmlCreateFile("HD.xml", "HDSys")
    end
    if not xml then return end

    local nodes = {
        { name = "HD1", fn = function() hdroad(true) end },
        { name = "HD2", fn = function() hdwater(true) end },
        { name = "HD3", fn = function() startDynamicSky(true) end },
        { name = "HD4", fn = function() hdGun(true) end }
    }

    for _, item in ipairs(nodes) do
        local node = xmlFindChild(xml, item.name, 0)
        if not node then
            node = xmlCreateChild(xml, item.name)
        end
        if node and xmlNodeGetValue(node) == "1" then
            setTimer(item.fn, 5000, 1)
        end
    end

    xmlSaveFile(xml)
    xmlUnloadFile(xml)
end

LoadHD()
