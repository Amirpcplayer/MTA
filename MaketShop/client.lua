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

addEventHandler("onClientRender",root,function()
    if not visible then return end
    local x,y,w,h=sx*0.68,sy*0.16,sx*0.29,sy*0.68
    dxDrawRectangle(x,y,w,h,tocolor(12,16,24,235))
    dxDrawText(screenMode=="shop" and "MAKET SHOP" or "MY BAG",x+20,y+16,x+w-20,y+55,tocolor(255,255,255),1.25,"default-bold","left","center")
    dxDrawText("Middle-click ya click rooye item baraye entekhab",x+20,y+55,x+w-20,y+82,tocolor(170,190,210),0.8,"default","left","center")
    rowRects={}
    for i,key in ipairs(rows) do
        local ry=y+95+(i-1)*((h-155)/6)
        dxDrawRectangle(x+12,ry,w-24,(h-155)/6-5,tocolor(35,43,56,235))
        local ownedItem=owned[key]~=nil
        local status=ownedItem and (owned[key] and "OFF" or "ON") or prices[key]
        if screenMode=="shop" then status=ownedItem and "KHARIDARI SHODE" or prices[key] end
        dxDrawText(names[key],x+25,ry,x+w*0.52,ry+45,tocolor(255,255,255),1,"default-bold","left","center")
        dxDrawText(status,x+w*0.52,ry,x+w-24,ry+45,ownedItem and tocolor(90,220,140) or tocolor(255,205,90),0.9,"default-bold","right","center")
        rowRects[i]={x=x+12,y=ry,w=w-24,h=(h-155)/6-5,key=key}
    end
    dxDrawText("ESC - Bastan",x+20,y+h-45,x+w-20,y+h-12,tocolor(210,210,210),0.9,"default","right","center")
end)

addEventHandler("onClientClick",root,function(button,state,mx,my)
    if not visible or button~="left" or state~="down" then return end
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
