---------- By Thunderking ----------
---------- Thunderking Always Is Here ----------
local dxfont0_font4 = dxCreateFont("information.ttf", 15)
local dxfont0_Rage = dxCreateFont("Rage.ttf", 16)
local Iran = dxCreateFont("Iran.ttf", 16)

local screenW, screenH = guiGetScreenSize()
localPlayer = getLocalPlayer()

r,g,b = 0,0,0
fademode = "free"

addEventHandler("onClientRender", root,function()
	if not getElementData(getLocalPlayer(),"disAll") then
		local CR,CG,CB = getPlayerNametagColor(localPlayer)
		if getElementData(localPlayer,"jtime") and tonumber(getElementData(localPlayer,"jtime")) >= 1 then
			dxDrawText("Jail Time : #ffffff"..getElementData(localPlayer,"jtime").."", screenW * 0.025, screenH * 0.6276, screenW * 0.25, screenH * 0.75, tocolor(254, 21, 27, 255), 1.00, dxfont0_font4, "left", "center", false, false, false, true, false)
		end
		
	end
end)


function RGBToHex(red, green, blue, alpha)
	-- Make sure RGB values passed to this function are correct
	if( ( red < 0 or red > 255 or green < 0 or green > 255 or blue < 0 or blue > 255 ) or ( alpha and ( alpha < 0 or alpha > 255 ) ) ) then
		return nil
	end
    if (red == 255 and green == 255 and blue == 255) then
	    return "#FFFF00"
	end
	-- Alpha check
	if alpha then
		return string.format("#%.2X%.2X%.2X%.2X", red, green, blue, alpha)
	else
		return string.format("#%.2X%.2X%.2X", red, green, blue)
	end

end

local rootElement = getRootElement()
local screenW5,screenH5 = guiGetScreenSize()
local x,y = guiGetScreenSize()
local resW5, resH5 = 1280, 720
local x5, y5 =  (screenW5/resW5), (screenH5/resH5)
local showINFO = true
local NowID = false
local screenW, screenH = guiGetScreenSize()
local newFont1 = dxCreateFont("information.ttf", 30)
local newFont2 = dxCreateFont("information.ttf", 32)

addEventHandler("onClientRender", getRootElement(),
function ()
	if showINFO then
		local ping = getPlayerPing(localPlayer)
		local time = getRealTime()

		local hours = time.hour
		if hours < 10 then
			hours = "0"..time.hour
		end

		local minutes = time.minute
		if minutes < 10 then
			minutes = "0"..time.minute
		end

		local seconds = time.second
		if seconds < 10 then
			seconds = "0"..time.second
		end

		local playerName = getPlayerName(localPlayer)
		local name =  getPlayerName( localPlayer ):gsub('#%x%x%x%x%x%x', '')
		local health = getElementHealth(getLocalPlayer())
		local colete = math.floor (getPedArmor(getLocalPlayer()))
		local r, g, b = getPlayerNametagColor ( getLocalPlayer() )
		if not NowID then
			NowID = getElementData(getLocalPlayer(),"ID")
		end

		if not getElementData(getLocalPlayer(),"disAll") then
        dxDrawText("#ffffffSaat:#ffffff "..hours.." : #ffffff"..minutes.." : #ffffff"..seconds,x5*22.5, y5*685, x5*0, y5*10,tocolor(73,208,141,255),0.5,newFont1,"left","top",false,false,false, true)
		--dxDrawText(""..RGBToHex(r,g,b).." " ..playerName.."#ffffff("..getElementData(localPlayer,"ID")..")",x5*25, y5*665, x5*1358, y5*40,tocolor(255,255,255,255),1.0,Iran,"left","top",false,false,false, true)
		--PanelSetting = guiCreateStaticImage( x5*12, y5*667, 45, 45, "icon.png", false)
		--Clickesh = guiCreateButton(x5*12, y5*667, 45, 45, "", false)
		--guiSetProperty(Clickesh, "HoverTextColour", "FFFE0000" )
		
		--guiSetAlpha(Clickesh, 0.25)
		
		
		
		
		
		local x,y = guiGetScreenSize() --(73,208,141,255)
		 if getElementData(getLocalPlayer(), "inpaintball") == true then
			 paintscore = getElementData(getLocalPlayer() ,"paintscore")
			 killscore = getElementData(getLocalPlayer() ,"paintballkills")
			 dxDrawText("#00ff00Score:#ffffff "..tostring(paintscore), screenW * 0.025, screenH * 0.6276, screenW * 0.1919, screenH * 0.6758, tocolor(254, 21, 27, 255), 1.00, dxfont0_font4, "left", "center", false, false, false, true, false)
			 dxDrawText("#00ff00Kill:#ffffff "..tostring(killscore), screenW * 0.025, screenH * 0.6976, screenW * 0.1919, screenH * 0.6758, tocolor(254, 21, 27, 255), 1.00, dxfont0_font4, "left", "center", false, false, false, true, false)
		 end
		 local screenW,screenH = guiGetScreenSize()
		 local resW, resH = 1280, 720
		 local x, y =  (screenW/resW), (screenH/resH)
		 
		local x,y = guiGetScreenSize()
		end
	end
	
end)
---------- By Thunderking ----------
---------- Thunderking Always Is Here ----------