local screenW , screenH = guiGetScreenSize()
local x, y = (screenW/1366) , (screenH/768)
local font = dxCreateFont("Files/Font4.ttf")

-- Maket Shop state is independent from server-synced element data.
local maketShopPanelOpen = false
addEvent("maket:panelState", true)
addEventHandler("maket:panelState", root, function(state)
    maketShopPanelOpen = state == true
    if maketShopPanelOpen then
        setPlayerHudComponentVisible("all", false)
    end
end)

addEventHandler("onClientRender", root, function()
    if maketShopPanelOpen then
        setPlayerHudComponentVisible("all", false)
    end
end, true, "high+100")
addEventHandler("onClientPreRender", root, function()
    if maketShopPanelOpen then
        setPlayerHudComponentVisible("all", false)
    end
end, true, "high+100")
setPlayerHudComponentVisible("armour", false)
setPlayerHudComponentVisible("wanted", false)
setPlayerHudComponentVisible("weapon", false)
setPlayerHudComponentVisible("money", false)
setPlayerHudComponentVisible("health", false)
setPlayerHudComponentVisible("clock", false)
setPlayerHudComponentVisible("breath", false)
setPlayerHudComponentVisible("ammo", false)
setPlayerHudComponentVisible("radio", false)

-- گرد کننده دور مربع 
function Rectangle(x, y, rx, ry, color, radius)
    rx = rx - radius * 2
    ry = ry - radius * 2
    x = x + radius 
    y = y + radius

    if (rx >= 0) and (ry >= 0) then
        dxDrawRectangle(x, y, rx, ry, color)
        dxDrawRectangle(x, y - radius, rx, radius, color)
        dxDrawRectangle(x, y + ry, rx, radius, color)
        dxDrawRectangle(x - radius, y, radius, ry, color)
        dxDrawRectangle(x + rx, y, radius, ry, color)

        dxDrawCircle(x, y, radius, 180, 270, color, color, 8)
        dxDrawCircle(x + rx, y, radius, 270, 360, color, color, 8)
        dxDrawCircle(x + rx, y + ry, radius, 0, 90, color, color, 8)
        dxDrawCircle(x, y + ry, radius, 90, 180, color, color, 8)
    end
end


-- function hud asli
function hud()
    if not maketShopPanelOpen and getElementData(localPlayer,"loggedIn") == true then
	if not getElementData(getLocalPlayer(),"disAll") then
        local color = math.sin(getTickCount()/1750)*255
        local money = getPlayerMoney(localPlayer)
        local health = getElementHealth(localPlayer)
        local armor = getPedArmor(localPlayer)
        local isICAHidden = getElementData(localPlayer, "ICA:hidden") == true
        local publicName = isICAHidden and tostring(getElementData(localPlayer, "ICA:Tag") or "ICA - ?????") or getPlayerName(localPlayer)
        local money = getPlayerMoney(localPlayer)
        local ping = getPlayerPing(localPlayer)

        if ping >= 70 then 
            r = 255
            g = 69 
            b = 0
        elseif ping >= 175 then 
            r = 255
            g = 0
            b = 0
        elseif ping < 70 then 
            r = 0
            g = 255
            b = 0
        end
        Rectangle(x*20 ,  y*728 , x*125 , y*25 , tocolor(20 , 20 , 20 , 175) , 8)--Saat
		
        Rectangle(x*1155 ,  y*65 , x*180 , y*75 , tocolor(20 , 20 , 20 , 175) , 8)
        Rectangle(x*1155 ,  y*25 , x*180 , y*25 , tocolor(20 , 20 , 20 , 175) , 8)
        dxDrawText("4Life MTA", x*1210 , y*29 , 0 , 0 , tocolor(color, color/19 , -color , 255) , x*1.5 , font)
        dxDrawText(" "..publicName,x*1160 , y*78 , x*1330 , y*101 , tocolor(255 , 255 ,255 ,255) , isICAHidden and 1.05 or 1.4 , font, "left", "center", false, false, false, true)
        if not isICAHidden then
            dxDrawText("ID: "..tostring(getElementData(localPlayer,"ID") or "-").." ",x*1260 , y*78 , 0 , 0 , tocolor(255 , 255 ,255 ,255) , 1.4 , font)
        end
        dxDrawText(" $"..money,x*1160 , y*110 , 0 , 0 , tocolor(0 , 255 ,0 ,255) , 1.4 , font)
        dxDrawText("Ping: ",x*1260 , y*108 , 0 , 0 , tocolor(255 , 255 ,255 ,255) , 1.4 , font)
        dxDrawText(""..ping,x*1290 , y*108 , 0 , 0 , tocolor(r , g ,b ,255) , 1.4 , font)
        Rectangle(x*1155 ,  y*147 , x*80 , y*20  , tocolor(20 , 20 , 20 , 175),8)
        Rectangle(x*1255 ,  y*147 , x*80 , y*20  , tocolor(20 , 20 , 20 , 175),8)
        Rectangle(x*1155 ,  y*147 , x*health/1.25 , y*20  , tocolor(175 , 0 , 0 , 255),8)
        Rectangle(x*1255 ,  y*147 , x*armor/1.25 , y*20  , tocolor(0 , 191 ,255 , 255),8)
        dxDrawImage(x*1185 ,  y*147 , x*20 , y*20 , "Files/Health.png" , 0 , 0 , 0)
        dxDrawImage(x*1286 ,  y*147 , x*20, y*20 , "Files/Armor.png" , 0 , 0 , 0)
		
		if getPedWeapon(localPlayer) >= 1 then
			Rectangle(x*1255 ,  y*180 , x*80 , y*40  , tocolor(20 , 20 , 20 , 175),8)
			Rectangle(x*1255 ,  y*224 , x*53 , y*15  , tocolor(20 , 20 , 20 , 175),8)
			dxDrawImage(x*1212 ,  y*180 , x*120, y*70 , "Weapons/"..getPedWeapon(localPlayer)..".png" , 0 , 0 , 0)
			dxDrawText(""..getPedAmmoInClip(localPlayer).."/"..getPedTotalAmmo(localPlayer)-getPedAmmoInClip(localPlayer).."",x*1260 , y*225 , 0 , 0 , tocolor(255,255,255,255) , 1.3 , font)
		end
		local Wanted = getPlayerWantedLevel(localPlayer)
		if Wanted == 0 then
		elseif Wanted == 1 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		elseif Wanted == 2 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*55 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*56 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		elseif Wanted == 3 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*55 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*56 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*85 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*86 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		elseif Wanted == 4 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*55 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*56 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*85 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*86 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*115 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*116 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		elseif Wanted == 5 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*55 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*56 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*85 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*86 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*115 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*116 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*145 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*146 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		elseif Wanted == 6 then
			Rectangle(x*1116 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*55 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*56 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*85 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*86 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*115 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*116 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1116 ,  y*145 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1118 ,  y*146 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
			Rectangle(x*1086 ,  y*25 , 30 , 30 , tocolor(20 , 20 , 20 , 175) , 8)
			dxDrawImage(x*1088 ,  y*26 , x*21, y*21 , "Files/Wanted.png" , 0 , 0 , 0)
		end
    end
    end
end
addEventHandler("onClientRender" , getRootElement() , hud)

-- ICA HIDE: replace the native name above every hidden player with the public tag.
-- No numeric player ID is drawn here; the real account/player name remains untouched.
local ICA_TAG_MAX_DISTANCE = 35
addEventHandler("onClientRender", root, function()
    local lx, ly, lz = getElementPosition(localPlayer)
    for _, target in ipairs(getElementsByType("player")) do
        if target ~= localPlayer and isElement(target) and isElementStreamedIn(target)
            and getElementData(target, "ICA:hidden") == true then
            local tag = tostring(getElementData(target, "ICA:Tag") or "ICA - ?????")
            local tx, ty, tz = getElementPosition(target)
            local distance = getDistanceBetweenPoints3D(lx, ly, lz, tx, ty, tz)
            if distance <= ICA_TAG_MAX_DISTANCE then
                local bx, by, bz = getPedBonePosition(target, 8)
                local sx, sy = getScreenFromWorldPosition(bx, by, bz + 0.35, 0.06)
                if sx and sy then
                    local scale = math.max(0.75, 1.15 - (distance / 45))
                    local alpha = math.max(90, 255 - (distance * 4))
                    dxDrawText(tag, sx + 1, sy + 1, sx + 1, sy + 1,
                        tocolor(0, 0, 0, alpha), scale, "default-bold", "center", "bottom", false, false, false, true)
                    dxDrawText(tag, sx, sy, sx, sy,
                        tocolor(255, 255, 255, alpha), scale, "default-bold", "center", "bottom", false, false, false, true)
                end
            end
        end
    end
end)

local hudTables = {
"ammo",
"armour",
"clock",
"health",
"money",
"weapon",
"wanted",
"area_name",
"vehicle_name",
"breath",
"clock"
}

addEventHandler("onClientResourceStart", resourceRoot,
    function()
	for id, hudComponents in ipairs(hudTables) do
		setPlayerHudComponentVisible(hudComponents, false)
	end
    end
)

ClickHP = guiCreateButton(x*1185 ,  y*147 , x*20 , y*20, "", false)
guiSetAlpha(ClickHP,0)
ClickArmor = guiCreateButton(x*1286 ,  y*147 , x*20, y*20, "", false)
guiSetAlpha(ClickArmor,0)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == ClickHP then
		HP = getElementHealth(localPlayer)
		outputChatBox("#00ff00(Hud-System): #ffffffHealth Shoma #cd0000"..HP.." #ffffffAst.",255,255,255,true)
	elseif source == ClickArmor then
		Arm = getPedArmor(localPlayer)
		outputChatBox("#00ff00(Hud-System): #ffffffArmor Shoma #00d7d7"..Arm.." #ffffffAst.",255,255,255,true)
	end
end)