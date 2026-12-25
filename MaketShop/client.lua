local visible, screenMode, itemData, owned = false, "shop", {}, {}

local function formatGold(value)
    local formatted = tostring(math.floor(tonumber(value) or 0))
    local sign = ""
    if formatted:sub(1, 1) == "-" then
        sign = "-"
        formatted = formatted:sub(2)
    end
    local grouped = ""
    while #formatted > 3 do
        grouped = "," .. formatted:sub(-3) .. grouped
        formatted = formatted:sub(1, -4)
    end
    return sign .. formatted .. grouped
end
local sx, sy = guiGetScreenSize()
local rows = {"m4","ak47","katana","sniper","money","deagle"}
local names = {m4="M4",ak47="AK47",katana="Katana",sniper="Sniper",money="Money",deagle="Deagle"}
local rowRects, buyRects = {}, {}
local closeRect, selectedKey = nil, nil
local hiddenPlayers, previewObjects = {}, {}
local savedHud = nil
local savedDisAll = nil
local hudComponents = {"radar","ammo","weapon","health","armour","breath","clock","money","area_name","vehicle_name","radio","wanted"}
local nearNPC = false
local inMaketSafeZone = false
local safeControls = {
    "fire", "aim_weapon", "next_weapon", "previous_weapon",
    "vehicle_fire", "vehicle_secondary_fire",
    "weapon_slot_0", "weapon_slot_1", "weapon_slot_2", "weapon_slot_3",
    "weapon_slot_4", "weapon_slot_5", "weapon_slot_6",
    "weapon_slot_7", "weapon_slot_8", "weapon_slot_9"
}
local previousSafeControls = {}

local function applyMaketSafeZone(state)
    state = state == true
    if inMaketSafeZone == state then return end
    inMaketSafeZone = state

    if state then
        for _, control in ipairs(safeControls) do
            previousSafeControls[control] = isControlEnabled(control)
            toggleControl(control, false)
        end
        setPedWeaponSlot(localPlayer, 0)
    else
        for _, control in ipairs(safeControls) do
            local wasEnabled = previousSafeControls[control]
            if wasEnabled ~= nil then
                toggleControl(control, wasEnabled)
            end
        end
        previousSafeControls = {}
    end
end

addEvent("maket:safezone", true)
addEventHandler("maket:safezone", resourceRoot, applyMaketSafeZone)

addEventHandler("onClientResourceStop", resourceRoot, function()
    if inMaketSafeZone then
        applyMaketSafeZone(false)
    end
end)

-- Extra client-side enforcement: even if another script changes the weapon slot,
-- force the player back to unarmed while inside the Maket Shop safe zone.
addEventHandler("onClientPreRender", root, function()
    if inMaketSafeZone and getPedWeaponSlot(localPlayer) ~= 0 then
        setPedWeaponSlot(localPlayer, 0)
    end
end)

local function clearPreview()
    for _, object in ipairs(previewObjects) do
        if isElement(object) then
            exports["[4L]Attach"]:detachElementFromBone(object)
            destroyElement(object)
        end
    end
    previewObjects = {}
end

local function createPreview(key)
    clearPreview()
    local data = itemData[key]
    if not data then return end

    for _, part in ipairs(data.parts or {}) do
        local object = createObject(part.model, 0, 0, 0)
        if object then
            setElementCollisionsEnabled(object, false)
            setElementDoubleSided(object, true)
            setObjectScale(object, part.scale or 1)
            setElementInterior(object, getElementInterior(localPlayer))
            setElementDimension(object, getElementDimension(localPlayer))
            local p, r = part.pos, part.rot
            local ok = exports["[4L]Attach"]:attachElementToBone(
                object, localPlayer, part.bone,
                p[1],p[2],p[3],r[1],r[2],r[3]
            )
            if ok then
                table.insert(previewObjects, object)
            else
                destroyElement(object)
            end
        end
    end
end

local function hideNativeHud()
    setPlayerHudComponentVisible("all", false)
    for _, component in ipairs(hudComponents) do
        setPlayerHudComponentVisible(component, false)
    end
end

local function restoreHud()
    for player, alpha in pairs(hiddenPlayers) do
        if isElement(player) then setElementAlpha(player, alpha) end
    end
    hiddenPlayers = {}
    showChat(true)
    -- Restore only the components that were visible before opening the shop.
    -- Never enable the whole GTA HUD here: the custom [4L]Hud intentionally
    -- keeps native components hidden, and enabling "all" makes them reappear.
    if savedHud then
        for component, wasVisible in pairs(savedHud) do
            setPlayerHudComponentVisible(component, wasVisible)
        end
    end
    savedHud = nil

    -- [4L]Hud reads disAll and skips its custom DX drawing while this is true.
    if savedDisAll ~= nil then
        setElementData(localPlayer, "disAll", savedDisAll, false)
        savedDisAll = nil
    else
        removeElementData(localPlayer, "disAll")
    end

    setCameraTarget(localPlayer)
    setElementFrozen(localPlayer, false)
    showCursor(false)
end

local function closePanel()
    visible = false
    triggerEvent("maket:panelState", localPlayer, false)
    clearPreview()
    restoreHud()
end

local function openWithE()
    if nearNPC and not visible then
        triggerServerEvent("maket:requestOpen", resourceRoot)
    end
end

addEvent("maket:nearby", true)
addEventHandler("maket:nearby", resourceRoot, function(state)
    nearNPC = state == true
    if nearNPC then
        bindKey("e", "down", openWithE)
    else
        unbindKey("e", "down", openWithE)
    end
end)

addEvent("maket:open", true)
addEventHandler("maket:open", resourceRoot, function(mode, data, ownedData)
    screenMode = mode
    itemData = data or {}
    owned = ownedData or {}
    visible = true
    triggerEvent("maket:panelState", localPlayer, true)
    selectedKey = nil

    if screenMode == "shop" then
        for _, key in ipairs(rows) do
            if owned[key] == nil then selectedKey = key break end
        end
        if not selectedKey then selectedKey = rows[1] end
        createPreview(selectedKey)
    else
        clearPreview()
    end

    if not savedHud then
        savedHud = {all = isPlayerHudComponentVisible("radar") or isPlayerHudComponentVisible("health")}
        for _, component in ipairs(hudComponents) do
            savedHud[component] = isPlayerHudComponentVisible(component)
        end
    end
    if savedDisAll == nil then
        savedDisAll = getElementData(localPlayer, "disAll")
    end
    -- Hide the custom [4L]Hud as well as GTA's native HUD.
    setElementData(localPlayer, "disAll", true, false)
    hiddenPlayers = {}
    for _, player in ipairs(getElementsByType("player", root, true)) do
        if player ~= localPlayer then
            hiddenPlayers[player] = getElementAlpha(player)
            setElementAlpha(player, 0)
        end
    end

    setElementFrozen(localPlayer, true)
    local x,y,z = getElementPosition(localPlayer)
    -- Place the camera behind the player and slightly to their right,
    -- using the player's current facing direction instead of world axes.
    local _,_,rz = getElementRotation(localPlayer)
    local angle = math.rad(rz)
    local distance, side = 4.2, 0.75
    local camX = x + math.sin(angle)*distance + math.cos(angle)*side
    local camY = y - math.cos(angle)*distance + math.sin(angle)*side
    setCameraMatrix(camX, camY, z+1.45, x, y, z+0.95)
    showChat(false)
    hideNativeHud()
    showCursor(true)
end)

addEvent("maket:owned", true)
addEventHandler("maket:owned", resourceRoot, function(data)
    owned = data or {}
end)

addEvent("maket:close", true)
addEventHandler("maket:close", resourceRoot, closePanel)

addEventHandler("onClientRender", root, function()
    if not visible then return end

    -- Some HUD resources re-enable GTA components while the shop is open.
    -- Re-hide native HUD every frame so it never appears beneath the custom HUD.
    hideNativeHud()

    local visibleRows = {}
    for _, key in ipairs(rows) do
        if screenMode == "shop" or owned[key] ~= nil then
            table.insert(visibleRows, key)
        end
    end

    local w = screenMode == "shop" and math.min(500, sx*0.43) or math.min(430, sx*0.37)
    local rowH = screenMode == "shop" and 48 or 46
    local h = 88 + (#visibleRows * (rowH + 7)) + 12
    local x = sx - w - 34
    local y = (sy - h) / 2

    dxDrawRectangle(x, y, w, h, tocolor(12,16,24,242))
    dxDrawRectangle(x, y, w, 52, tocolor(25,34,48,250))
    dxDrawText(screenMode == "shop" and "MAKET SHOP" or "MY BAG",
        x+18, y+5, x+w-62, y+47, tocolor(255,255,255), 1.12, "default-bold", "left", "center")

    closeRect = {x=x+w-43, y=y+9, w=32, h=32}
    dxDrawRectangle(closeRect.x, closeRect.y, closeRect.w, closeRect.h, tocolor(190,55,65,235))
    dxDrawText("X", closeRect.x, closeRect.y, closeRect.x+closeRect.w, closeRect.y+closeRect.h,
        tocolor(255,255,255), 1.05, "default-bold", "center", "center")

    local subtitle = screenMode == "shop"
        and "Select an item to preview it, then press BUY."
        or "Click an accessory to turn it ON or OFF."
    dxDrawText(subtitle, x+18, y+55, x+w-18, y+82,
        tocolor(170,190,210), 0.78, "default", "left", "center")

    rowRects, buyRects = {}, {}
    for i, key in ipairs(visibleRows) do
        local ry = y + 88 + (i-1)*(rowH+7)
        local selected = screenMode == "shop" and selectedKey == key
        dxDrawRectangle(x+12, ry, w-24, rowH,
            selected and tocolor(52,76,103,245) or tocolor(35,43,56,238))

        dxDrawText(names[key], x+24, ry, x+125, ry+rowH,
            tocolor(255,255,255), 0.9, "default-bold", "left", "center")

        if screenMode == "shop" then
            dxDrawText(formatGold(itemData[key].price) .. " Gold",
                x+132, ry, x+w-128, ry+rowH,
                tocolor(255,205,90), 0.83, "default-bold", "center", "center")

            local alreadyOwned = owned[key] ~= nil
            local bx, by, bw, bh = x+w-108, ry+8, 84, rowH-16
            dxDrawRectangle(bx, by, bw, bh,
                alreadyOwned and tocolor(75,85,95,230) or tocolor(42,145,95,245))
            dxDrawText(alreadyOwned and "OWNED" or "BUY", bx, by, bx+bw, by+bh,
                tocolor(255,255,255), 0.78, "default-bold", "center", "center")
            if not alreadyOwned then
                table.insert(buyRects, {x=bx,y=by,w=bw,h=bh,key=key})
            end
        else
            local status = owned[key] and "ON" or "OFF"
            local color = owned[key] and tocolor(90,220,140) or tocolor(210,190,120)
            dxDrawText(status, x+w-104, ry, x+w-25, ry+rowH,
                color, 0.9, "default-bold", "right", "center")
        end

        table.insert(rowRects, {x=x+12,y=ry,w=w-24,h=rowH,key=key})
    end
end)

addEventHandler("onClientClick", root, function(button, state, mx, my)
    if not visible or button ~= "left" or state ~= "down" then return end

    if closeRect and mx >= closeRect.x and mx <= closeRect.x+closeRect.w
        and my >= closeRect.y and my <= closeRect.y+closeRect.h then
        closePanel()
        return
    end

    if screenMode == "shop" then
        for _, r in ipairs(buyRects) do
            if mx >= r.x and mx <= r.x+r.w and my >= r.y and my <= r.y+r.h then
                triggerServerEvent("maket:buy", resourceRoot, r.key)
                return
            end
        end
        for _, r in ipairs(rowRects) do
            if mx >= r.x and mx <= r.x+r.w and my >= r.y and my <= r.y+r.h then
                selectedKey = r.key
                createPreview(selectedKey)
                return
            end
        end
    else
        for _, r in ipairs(rowRects) do
            if mx >= r.x and mx <= r.x+r.w and my >= r.y and my <= r.y+r.h then
                triggerServerEvent("maket:toggle", resourceRoot, r.key)
                return
            end
        end
    end
end)

-- The bag/shop window is closed only with its X button. ESC is not bound.
