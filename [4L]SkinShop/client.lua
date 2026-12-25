sx, sy = guiGetScreenSize();

local zoom = 1
if sx < 1920 then
    zoom = math.min(1, 1920 / sx)
end
 
mrkShop = {
    {2244.3818359375,-1665.1354980469,15.4765625},
}

for k,v in pairs(mrkShop) do
    local markerWtr = createMarker(v[1],v[2],v[3]-1, "cylinder", 1, 0, 172, 230, 0)
    createPickup ( v[1], v[2], v[3], 3, 1318, 1 )
    setElementData(markerWtr, "markerIdleShop", true)
    blipshop = createBlipAttachedTo ( markerWtr, 45 )
    setBlipVisibleDistance(blipshop, 250)
end

local manSkins = { 
    [1] = 2,
    [2] = 3,
    [3] = 4,
    [4] = 5,
    [5] = 7,
    [6] = 8,
    [7] = 14,
    [8] = 15,
    [9] = 16,
    [10] = 10,
}; 

local manSkinMoney = { 
    [1] = 50000,
    [2] = 50000,    
    [3] = 50000,    
    [4] = 50000,  
    [5] = 50000,     
    [6] = 50000,   
    [7] = 50000,     
    [8] = 50000,     
    [9] = 50000,    
    [10] = 50000,     
}; 


local womanSkins = { 
    [1]  = 9,  
    [2]  = 10,    
    [3]  = 11,   
    [4]  = 12,   
    [5]  = 13,    
    [6]  = 31,    
    [7]  = 38,
    [8]  = 39, 
    [9]  = 40,  
    [10] = 41,  
}; 

local womanSkinMoney = { 
    [1]  = 50000,
    [2]  = 50000,    
    [3]  = 50000,    
    [4]  = 50000,  
    [5]  = 50000,     
    [6]  = 50000,  
    [7]  = 50000,  
    [8]  = 50000, 
    [9]  = 50000, 
    [10] = 50000,   	
}; 

local font_bold_define = dxCreateFont( "Files/calibri_bold.ttf", 34/zoom );
--
local font_default_16 = dxCreateFont( "Files/calibri_default.ttf", 16/zoom );
local font_default_14 = dxCreateFont( "Files/calibri_default.ttf", 14/zoom );
local font_default_12 = dxCreateFont( "Files/calibri_default.ttf", 12/zoom );
--
local font_bold_16 = dxCreateFont( "Files/calibri_bold.ttf", 16/zoom );
local font_bold_14 = dxCreateFont( "Files/calibri_bold.ttf", 14/zoom );
local font_bold_12 = dxCreateFont( "Files/calibri_bold.ttf", 12/zoom );

local stateDrawShop = false;

local bArrowLeft = dxCreateTexture( "Files/left.png", "argb", true, "clamp" )
local bArrowRight = dxCreateTexture( "Files/right.png", "argb", true, "clamp" )

local listMan = 1;
local indexManList = #manSkins;

local listWoman = 1;
local indexWomanList = #womanSkins;

local count = ""

local pedPossition = {224.37321472168,-6.0603280067444,1002.2109375, 180};
local pedPrewiev = createPed( manSkins[listMan], unpack( pedPossition ));
setElementFrozen( pedPrewiev, true ); 
setElementInterior( pedPrewiev, 5 )
setElementDimension( pedPrewiev, 1 )

function playClick()
	local ClickSound = playSound("Sounds/Click.mp3",false)
	setSoundVolume(ClickSound,1.00)
end

addEventHandler("onClientRender", root, 
	function ()
		if stateDrawShop == true then
            dxDrawText("Skin Shop", 35/zoom, 25/zoom, 250/zoom, 25/zoom, tocolor ( 255, 255, 255, 200 ), 1, font_bold_define, "left", "top", false, false, false, true);
            dxDrawText("#00ff004#ffffffLi#ff0000fe #ffffffMTA", 37/zoom, 80/zoom, 250/zoom, 25/zoom, tocolor ( 255, 255, 255, 200 ), 1, font_default_14, "left", "top", false, false, false, true);
            dxDrawText("__________________________", 37/zoom, 90/zoom, 250/zoom, 25/zoom, tocolor ( 255, 255, 255, 50 ), 1, font_default_14, "left", "top", false, false, false, true);
            dxDrawText("Money: #00ff00$"..convertNumber(getPlayerMoney()), 37/zoom, 114/zoom, 250/zoom, 25/zoom, tocolor ( 255, 255, 255, 200 ), 1, font_default_14, "left", "top", false, false, false, true);
		    --
            dxDrawArrow((sx-450/zoom)/2, sy-100/zoom, 50/zoom, 57/zoom, "<")
				local sex = tonumber(getElementData(localPlayer,"pGenderSkin"))
				if sex == 1 then
					dxDrawButton((sx-250/zoom)/2, sy-100/zoom, 250/zoom, 52/zoom, "Buy\n$"..convertNumber(manSkinMoney[listMan]), font_default_14)
				elseif sex == 2 then
					dxDrawButton((sx-250/zoom)/2, sy-100/zoom, 250/zoom, 52/zoom, "Buy\n$"..convertNumber(womanSkinMoney[listWoman]), font_default_14)
				end
		    dxDrawArrow((sx+345/zoom)/2, sy-100/zoom, 50/zoom, 57/zoom, ">")
		    --
		    if dxDrawCursor(sx-125/zoom, 40/zoom, 70/zoom, 70/zoom) then
                dxDrawText("X", sx-125/zoom, 40/zoom, sx-125/zoom+70/zoom, 40/zoom+70/zoom, tocolor ( 250, 0, 0, 150 ), 1, font_bold_define, "center", "center", false, false, false, true);
		    else
		    	dxDrawText("X", sx-125/zoom, 40/zoom, sx-125/zoom+70/zoom, 40/zoom+70/zoom, tocolor ( 255, 255, 255, 100 ), 1, font_bold_define, "center", "center", false, false, false, true);
		    end 
		end
	end
)

addEventHandler("onClientClick", root, 
	function(button, state, x, y)
	    if stateDrawShop == true and (button == "left") and (state == "up") then
	    	if dxDrawCursor(sx-125/zoom, 40/zoom, 70/zoom, 70/zoom) then
	    		count = ""
	    		closeShop()
	    	elseif dxDrawCursor((sx-250/zoom)/2, sy-100/zoom, 250/zoom, 52/zoom) then
	    		if getPlayerMoney() > manSkinMoney[listMan] then
	    		    local botPrewiev = getElementModel(pedPrewiev) 
	    		    local count = manSkinMoney[listMan]
                    triggerServerEvent( "takeMoneyForSkin", localPlayer, botPrewiev, count)
                    closeShop()
					playClick()
	    		else
					exports["[4L]Notification"]:addNotification("Shoma Pool Kafi Nadarid", "error")
	    			closeShop() 
	    		end
	    	elseif dxDrawCursor((sx+345/zoom)/2, sy-100/zoom, 50/zoom, 57/zoom) then
			    local sex = tonumber(getElementData(localPlayer,"pGenderSkin"))
	    		if sex == 1 then 
	    			if ( listMan == indexManList ) then
                    	listMan = 1;
                	else
                   		listMan = listMan + 1;
                	end
               		setElementModel( pedPrewiev, manSkins[listMan] );
               		count = manSkinMoney[listMan] 
					playClick()
               	elseif sex == 2 then 
                    if ( listWoman == indexWomanList ) then
                    	listWoman = 1;
                	else
                   		listWoman = listWoman + 1;
                	end
               		setElementModel( pedPrewiev, womanSkins[listWoman] );
               		count = womanSkinMoney[listWoman] 
					playClick()
               	end
	    	elseif dxDrawCursor((sx-450/zoom)/2, sy-100/zoom, 50/zoom, 57/zoom) then
			    local sex = tonumber(getElementData(localPlayer,"pGenderSkin"))
	    		if sex == 1 then 
	    			if ( listMan == 1 ) then
                    	listMan = indexManList;
                	else
                    	listMan = listMan - 1;
                	end
					playClick()
                	setElementModel( pedPrewiev, manSkins[listMan] );
                	count = manSkinMoney[listMan]
                elseif sex == 2 then
                	if ( listWoman == 1 ) then
                    	listWoman = indexWomanList;
                	else
                    	listWoman = listWoman - 1;
                	end
					playClick()
                	setElementModel( pedPrewiev, womanSkins[listWoman] );
                	count = womanSkinMoney[listWoman]
                end 
	    	end 
	    end
	end
)

function closeShop()
	stateDrawShop = false
    showCursor(false) 
	fadeCamera( false, 2 );
	setTimer (function ()
	    fadeCamera( true, 1 );
	    setElementInterior( localPlayer, 0 )
        setElementDimension( localPlayer, 0 )
        startVignette(false)
        showChat(true)
		setPlayerHudComponentVisible("all", true)
        setCameraTarget(localPlayer)
        setElementFrozen(localPlayer, false)
        setElementData(localPlayer, "visibleInterface", true)
		setPlayerHudComponentVisible("armour", false)
		setPlayerHudComponentVisible("wanted", false)
		setPlayerHudComponentVisible("weapon", false)
		setPlayerHudComponentVisible("money", false)
		setPlayerHudComponentVisible("health", false)
		setPlayerHudComponentVisible("clock", false)
		setPlayerHudComponentVisible("breath", false)
		setPlayerHudComponentVisible("ammo", false)
		setPlayerHudComponentVisible("radio", false)
		setPlayerHudComponentVisible("area_name", false)
		setPlayerHudComponentVisible("vehicle_name", false)
		setElementData(localPlayer,"disAll",false)
	end, 2500, 1)  
end

addEventHandler("onClientMarkerHit", root, 
	function(player)
	    if getElementData(source, "markerIdleShop") == true then 
	        if player == localPlayer then
			if isPedInVehicle(localPlayer) then
			else
			    local sex = tonumber(getElementData(localPlayer,"pGenderSkin"))
	        	if sex == 1 then 
	        		setElementModel(pedPrewiev, manSkins[listMan])
	        	elseif sex == 2 then
	        	    setElementModel(pedPrewiev, womanSkins[listWoman]) 
	        	end
	        	setElementFrozen(localPlayer, true)
	        	fadeCamera( false, 2 );
                setElementData(localPlayer, "visibleInterface", false)
	        	setTimer (function ()
	        		fadeCamera( true, 1 );
                    setCameraMatrix ( 226.37321472168,-10.0603280067444,1002.2109375, 176.92398071289,90.338027954102, 1002.1946875 );
                    setElementInterior( localPlayer, 5 )
                    setElementDimension( localPlayer, 1 )
                    startVignette(true)
                    stateDrawShop = true
                    showCursor(true) 
                    showChat(false)
					setPlayerHudComponentVisible("all", false)
					setElementData(localPlayer,"disAll",true)
                    setElementFrozen(localPlayer, true)
                end, 2500, 1)
            end
            end
		end
	end
)

local screenWidth, screenHeight = guiGetScreenSize()
local screenSource	= dxCreateScreenSource(screenWidth, screenHeight)
local darkness		= 0.5
local radius		= 10

function startVignette(state)
	if state == true then 
		vignetteShader = dxCreateShader("Files/shader.fx")
		if not(vignetteShader) then
			return
		end
	    addEventHandler("onClientPreRender", root, renderVignette)
	else
		removeEventHandler("onClientPreRender", root, renderVignette)
    end
end

function renderVignette()
	dxUpdateScreenSource(screenSource)
	if(vignetteShader) then
		dxSetShaderValue(vignetteShader, "ScreenSource", screenSource)
		dxSetShaderValue(vignetteShader, "radius", radius)
		dxSetShaderValue(vignetteShader, "darkness", darkness)
		dxDrawImage(0, 0, screenWidth, screenHeight, vignetteShader)
	end
end

function convertNumber(number)  
	local formatted = number  
	while true do      
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1 %2')    
		if (k == 0) then      
			break   
		end  
	end  
	return formatted
end

function dxDrawButton(x, y, w, h, text, font)
	if dxDrawCursor(x, y, w, h) then
	    dxDrawRectangle(x, y, w, h, tocolor(0, 200, 0, 180), false) 
	    dxDrawShadowText(text, x, y, x+w, y+h, tocolor ( 255, 255, 255, 255 ), 1, font, "center", "center", false, false, false, true);
	else
		dxDrawRectangle(x, y, w, h, tocolor(0, 200, 0, 150), false) 
		dxDrawShadowText(text, x, y, x+w, y+h, tocolor ( 255, 255, 255, 235 ), 1, font, "center", "center", false, false, false, true);
	end 
end

function dxDrawCursor(x,y,w,h)
	if isCursorShowing() then
		local mx,my = getCursorPosition() 
		local cursorx,cursory = mx*sx, my*sy
		if cursorx > x and cursorx < x + w and cursory > y and cursory < y + h then
			return true
		end
	end
    return false
end

function dxDrawShadowText( text, x, y, w, h, color, scale, font, alignX, alignY, clip, wordBreak, postGUI, colorCode )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x - 1, y - 1, w - 1, h - 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x + 1, y - 1, w + 1, h - 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x - 1, y + 1, w - 1, h + 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x + 1, y + 1, w + 1, h + 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x - 1, y, w - 1, h, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x + 1, y, w + 1, h, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x, y - 1, w, h - 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true )
    dxDrawText ( text:gsub( "#%x%x%x%x%x%x", "" ), x, y + 1, w, h + 1, tocolor ( 0, 0, 0, 15 ), scale, font, alignX, alignY, clip, wordBreak, false, true)
    dxDrawText ( text, x, y, w, h, color, scale, font, alignX, alignY, clip, wordBreak, postGUI, true )
end

function dxDrawArrow(x, y, w, h, type)
	if type == "<" then
		if dxDrawCursor(x, y, w, h) then
	    	dxDrawImage(x-2/zoom, y-2/zoom, w+4/zoom, h+4/zoom, bArrowLeft, 0, 0, 0, tocolor(255, 255, 255, 235), false) 
		else
            dxDrawImage(x, y, w, h, bArrowLeft, 0, 0, 0, tocolor(255, 255, 255, 225), false) 
		end
	elseif type == ">" then 
		if dxDrawCursor(x, y, w, h) then
	    	dxDrawImage(x-2/zoom, y-2/zoom, w+4/zoom, h+4/zoom, bArrowRight, 0, 0, 0, tocolor(255, 255, 255, 235), false) 
		else
            dxDrawImage(x, y, w, h, bArrowRight, 0, 0, 0, tocolor(255, 255, 255, 225), false) 
		end
	end
end