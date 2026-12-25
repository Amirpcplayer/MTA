local screenW, screenH = guiGetScreenSize()
local getPanelLayout

local hdPanelOpen = false
local closeButtonHovered = false

local function updateCloseButtonHover(cursorX, cursorY)
    if not hdPanelOpen or not cursorX or not cursorY then
        closeButtonHovered = false
        return
    end

    local p = getPanelLayout()
    closeButtonHovered = cursorX >= p.closeX and cursorX <= p.closeX + p.closeW
        and cursorY >= p.closeY and cursorY <= p.closeY + p.closeH
end
local hdStates = {
    road = false,
    water = false,
    sky = false,
    weapon = false
}

local hdOptions = {
    { key = "road", xml = "HD1", offImage = "Data/World_0.png", onImage = "Data/World_1.png" },
    { key = "water", xml = "HD2", offImage = "Data/Water_0.png", onImage = "Data/Water_1.png" },
    { key = "sky", xml = "HD3", offImage = "Data/Sky_0.png", onImage = "Data/Sky_1.png" },
    { key = "weapon", xml = "HD4", offImage = "Data/Weapon_0.png", onImage = "Data/Weapon_1.png" }
}

getPanelLayout = function()
    local scale = math.min(screenW / 900, screenH / 650, 1)
    local panelW, panelH = 700 * scale, 313 * scale
    local panelX, panelY = (screenW - panelW) / 2, (screenH - panelH) / 2
    local margin, gap = 20 * scale, 7 * scale
    local slotW = (panelW - margin * 2 - gap * 3) / 4
    local cardW = slotW
    local cardY, cardH = panelY + 39 * scale, 175 * scale

    return {
        scale = scale,
        x = panelX, y = panelY, w = panelW, h = panelH,
        cardX = panelX + margin, cardY = cardY,
        cardW = cardW, cardH = cardH, gap = gap,
        closeW = 239 * scale, closeH = 55 * scale,
        closeX = panelX + (panelW - 239 * scale) / 2,
        closeY = panelY + 244 * scale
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

addCommandHandler("hd", function()
    if not hdPanelOpen then
        readHDStates()
    end
    hdPanelOpen = not hdPanelOpen
    closeButtonHovered = false
    showCursor(hdPanelOpen)
end)

addEventHandler("onClientCursorMove", root, function(_, _, absoluteX, absoluteY)
    if hdPanelOpen then
        updateCloseButtonHover(absoluteX, absoluteY)
    else
        closeButtonHovered = false
    end
end)

addEventHandler("onClientRender", root, function()
    if not hdPanelOpen then return end

    local p = getPanelLayout()

    -- Keep the original panel background and original option/close images.
    dxDrawImage(p.x, p.y, p.w, p.h, "Data/Background.png")

    for i, option in ipairs(hdOptions) do
        local x = p.cardX + (i - 1) * (p.cardW + p.gap)
        local image = hdStates[option.key] and option.onImage or option.offImage
        dxDrawImage(x, p.cardY, p.cardW, p.cardH, image)
    end

    -- Refresh from the current cursor position as a fallback, then draw the hover state.
    if isCursorShowing() then
        local cursorX, cursorY = getCursorPosition()
        if cursorX and cursorY then
            updateCloseButtonHover(cursorX * screenW, cursorY * screenH)
        else
            closeButtonHovered = false
        end
    else
        closeButtonHovered = false
    end

    local closeImage = closeButtonHovered and "Data/CloseButton_0.png" or "Data/CloseButton.png"
    dxDrawImage(p.closeX, p.closeY, p.closeW, p.closeH, closeImage)
end)

addEventHandler("onClientClick", root, function(button, state, absoluteX, absoluteY)
    if not hdPanelOpen or button ~= "left" or state ~= "down" then return end

    local p = getPanelLayout()

    for i, option in ipairs(hdOptions) do
        local x = p.cardX + (i - 1) * (p.cardW + p.gap)
        if absoluteX >= x and absoluteX <= x + p.cardW
            and absoluteY >= p.cardY and absoluteY <= p.cardY + p.cardH then
            toggleHDOption(option.key)
            return
        end
    end

    if absoluteX >= p.closeX and absoluteX <= p.closeX + p.closeW
        and absoluteY >= p.closeY and absoluteY <= p.closeY + p.closeH then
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
