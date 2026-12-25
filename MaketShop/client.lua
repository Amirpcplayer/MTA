local visible, screenMode, itemData, owned = false, "shop", {}, {}
local sx, sy = guiGetScreenSize()
local rows = {"m4","ak47","katana","sniper","money","deagle"}
local names = {m4="M4",ak47="AK47",katana="Katana",sniper="Sniper",money="Money",deagle="Deagle"}
local prices = {m4="15,000 Gold",ak47="17,000 Gold",katana="20,000 Gold",sniper="30,000 Gold",money="10,000 Gold",deagle="5,000 Gold"}
local rowRects = {}
local hiddenPlayers = {}

local function restoreHud()
    for player, alpha in pairs(hiddenPlayers) do
        if isElement(player) then setElementAlpha(player, alpha) end
    end
    hiddenPlayers = {}
    showChat(true)
    for _, component in ipairs({"all","radar","ammo","weapon","health","armour","breath","clock","money","area_name","vehicle_name","radio","wanted"}) do
        setPlayerHudComponentVisible(component, true)
    end
    setCameraTarget(localPlayer)
    setElementFrozen(localPlayer,false)
    showCursor(false)
end

local function closePanel()
    visible=false
    restoreHud()
end

addEvent("maket:open",true)
addEventHandler("maket:open",resourceRoot,function(mode,data,ownedData)
    screenMode=mode
    itemData=data or {}
    owned=ownedData or {}
    visible=true
    hiddenPlayers = {}
    for _, player in ipairs(getElementsByType("player", root, true)) do
        if player ~= localPlayer then
            hiddenPlayers[player] = getElementAlpha(player)
            setElementAlpha(player, 0)
        end
    end
    setElementFrozen(localPlayer,true)
    local x,y,z=getElementPosition(localPlayer)
    setCameraMatrix(x+3.2,y-3.8,z+1.35,x,y,z+0.9)
    showChat(false)
    for _, component in ipairs({"all","radar","ammo","weapon","health","armour","breath","clock","money","area_name","vehicle_name","radio","wanted"}) do
        setPlayerHudComponentVisible(component,false)
    end
    showCursor(true)
end)

addEvent("maket:owned",true)
addEventHandler("maket:owned",resourceRoot,function(data) owned=data or {} end)
addEvent("maket:close",true)
addEventHandler("maket:close",resourceRoot,closePanel)

local closeRect = nil

addEventHandler("onClientRender",root,function()
    if not visible then return end
    local bagRows = {}
    if screenMode == "bag" then
        for _, key in ipairs(rows) do if owned[key] ~= nil then table.insert(bagRows,key) end end
    else
        for _, key in ipairs(rows) do table.insert(bagRows,key) end
    end

    local w,h,x,y
    if screenMode=="bag" then
        w=math.min(430,sx*0.36)
        h=math.max(150,104+(#bagRows*58))
        x,y=(sx-w)/2,(sy-h)/2
    else
        w,h=sx*0.29,sy*0.68
        x,y=sx*0.68,sy*0.16
    end

    dxDrawRectangle(x,y,w,h,tocolor(12,16,24,242))
    dxDrawRectangle(x,y,w,52,tocolor(25,34,48,250))
    dxDrawText(screenMode=="shop" and "MAKET SHOP" or "MY BAG",
        x+18,y+5,x+w-62,y+47,tocolor(255,255,255),1.15,"default-bold","left","center")
    closeRect={x=x+w-43,y=y+9,w=32,h=32}
    dxDrawRectangle(closeRect.x,closeRect.y,closeRect.w,closeRect.h,tocolor(190,55,65,235))
    dxDrawText("X",closeRect.x,closeRect.y,closeRect.x+closeRect.w,closeRect.y+closeRect.h,
        tocolor(255,255,255),1.1,"default-bold","center","center")
    dxDrawText(screenMode=="bag" and "Purchased accessories only" or "Click an item to purchase",
        x+18,y+55,x+w-18,y+82,tocolor(170,190,210),0.82,"default","left","center")

    rowRects={}
    if #bagRows==0 then
        dxDrawText("Hich bagi kharidari nakardeid.",x+18,y+91,x+w-18,y+h-18,
            tocolor(220,225,235),0.95,"default-bold","center","center")
    else
        local rowH=screenMode=="bag" and 48 or ((h-155)/6-5)
        local gap=screenMode=="bag" and 7 or 5
        for i,key in ipairs(bagRows) do
            local ry=y+(screenMode=="bag" and 88 or 95)+(i-1)*(rowH+gap)
            dxDrawRectangle(x+12,ry,w-24,rowH,tocolor(35,43,56,238))
            local ownedItem=owned[key]~=nil
            local status=screenMode=="shop" and (ownedItem and "KHARIDARI SHODE" or prices[key]) or (owned[key] and "ON" or "OFF")
            dxDrawText(names[key],x+25,ry,x+w*0.52,ry+rowH,
                tocolor(255,255,255),0.95,"default-bold","left","center")
            dxDrawText(status,x+w*0.52,ry,x+w-25,ry+rowH,
                ownedItem and tocolor(90,220,140) or tocolor(255,205,90),
                0.88,"default-bold","right","center")
            rowRects[#rowRects+1]={x=x+12,y=ry,w=w-24,h=rowH,key=key}
        end
    end
    if screenMode=="shop" then
        dxDrawText("ESC - Close",x+18,y+h-38,x+w-18,y+h-10,
            tocolor(210,210,210),0.82,"default","right","center")
    end
end)

addEventHandler("onClientClick",root,function(button,state,mx,my)
    if not visible or button~="left" or state~="down" then return end
    if closeRect and mx>=closeRect.x and mx<=closeRect.x+closeRect.w
        and my>=closeRect.y and my<=closeRect.y+closeRect.h then
        closePanel()
        return
    end
    for _,r in ipairs(rowRects) do
        if mx>=r.x and mx<=r.x+r.w and my>=r.y and my<=r.y+r.h then
            if screenMode=="shop" then
                if owned[r.key]==nil then triggerServerEvent("maket:buy",resourceRoot,r.key) end
            elseif owned[r.key]~=nil then
                triggerServerEvent("maket:toggle",resourceRoot,r.key)
            end
            return
        end
    end
end)

bindKey("escape","down",function()
    if visible then
        closePanel()
        cancelEvent()
    end
end)
