function getElementSpeed(element,unit)
if (unit == nil) then unit = 0 end
if (isElement(element)) then
local x,y,z = getElementVelocity(element)
if (unit=="mph" or unit==1 or unit =='1') then
return math.floor((x^2 + y^2 + z^2) ^ 0.5 * 100)
else
return math.floor((x^2 + y^2 + z^2) ^ 0.5 * 100 * 1.609344)
end
else
return false
end
end		
local EnigneOn = false 
local Rotate = 0
addEvent("EngineOn",true)
addEventHandler("EngineOn",root,function()
	EngineOn = true

end)
addEvent("EngineOff",true)
addEventHandler("EngineOff",root,function()
	EngineOn = false

end)
function math.round(number, decimals, method)
    decimals = decimals or 0
    local factor = 10 ^ decimals
    if (method == "ceil" or method == "floor") then return math[method](number * factor) / factor
    else return tonumber(("%."..decimals.."f"):format(number)) end
end
addEventHandler( "onClientResourceStart", resourceRoot,
	function()
		setElementData(getLocalPlayer(), "nowSpeedo", true)
        hudMaskShader = dxCreateShader("hud_mask.fx")
		radarTexture = dxCreateTexture("images/speedofeher.png")
		maskTexture1 = dxCreateTexture("images/speedo.png")
		
		
		bAllValid = hudMaskShader and radarTexture and maskTexture1

		if not bAllValid then
		else
			dxSetShaderValue( hudMaskShader, "sPicTexture", radarTexture )
			dxSetShaderValue( hudMaskShader, "sMaskTexture", maskTexture1 )
		end
		
		
        hudMaskShader2 = dxCreateShader("hud_mask.fx")
		radarTexture2 = dxCreateTexture("images/speedofeher.png")
		maskTexture12 = dxCreateTexture("images/speedo.png")

		
		bAllValid2 = hudMaskShader2 and radarTexture2 and maskTexture12

		if not bAllValid2 then
		else
			dxSetShaderValue( hudMaskShader2, "sPicTexture", radarTexture2 )
			dxSetShaderValue( hudMaskShader2, "sMaskTexture", maskTexture12 )
		end
        hudMaskShader3 = dxCreateShader("hud_mask.fx")
		radarTexture3 = dxCreateTexture("images/speedofeher.png")
		maskTexture13 = dxCreateTexture("images/speedo.png")

		
		bAllValid3 = hudMaskShader3 and radarTexture3 and maskTexture13

		if not bAllValid3 then
		else
			dxSetShaderValue( hudMaskShader3, "sPicTexture", radarTexture3 )
			dxSetShaderValue( hudMaskShader3, "sMaskTexture", maskTexture13 )
		end
		
        hudMaskShader4 = dxCreateShader("hud_mask.fx")
		radarTexture4 = dxCreateTexture("images/speedofeher.png")
		maskTexture14 = dxCreateTexture("images/speedo.png")

		
		bAllValid4 = hudMaskShader4 and radarTexture4 and maskTexture14

		if not bAllValid4 then
		else
			dxSetShaderValue( hudMaskShader4, "sPicTexture", radarTexture4 )
			dxSetShaderValue( hudMaskShader4, "sMaskTexture", maskTexture14 )
		end
		
        hudMaskShader5 = dxCreateShader("hud_mask.fx")
		radarTexture5 = dxCreateTexture("images/speedofeher.png")
		maskTexture15 = dxCreateTexture("images/speedo.png")

		
		bAllValid5 = hudMaskShader5 and radarTexture5 and maskTexture15

		if not bAllValid5 then
		else
			dxSetShaderValue( hudMaskShader5, "sPicTexture", radarTexture5 )
			dxSetShaderValue( hudMaskShader5, "sMaskTexture", maskTexture15 )
		end
		
        hudMaskShader6 = dxCreateShader("hud_mask.fx")
		radarTexture6 = dxCreateTexture("images/speedofeher.png")
		maskTexture16 = dxCreateTexture("images/speedo.png")

		
		bAllValid6 = hudMaskShader6 and radarTexture6 and maskTexture16

		if not bAllValid6 then
		else
			dxSetShaderValue( hudMaskShader6, "sPicTexture", radarTexture6 )
			dxSetShaderValue( hudMaskShader6, "sMaskTexture", maskTexture16 )
		end
		
        hudMaskShader7 = dxCreateShader("hud_mask.fx")
		radarTexture7 = dxCreateTexture("images/speedofeher.png")
		maskTexture17 = dxCreateTexture("images/speedo.png")

		
		bAllValid7 = hudMaskShader7 and radarTexture7 and maskTexture17

		if not bAllValid7 then
		else
			dxSetShaderValue( hudMaskShader7, "sPicTexture", radarTexture7 )
			dxSetShaderValue( hudMaskShader7, "sMaskTexture", maskTexture17 )
		end
		
        hudMaskShader8 = dxCreateShader("hud_mask.fx")
		radarTexture8 = dxCreateTexture("images/speedofeher.png")
		maskTexture18 = dxCreateTexture("images/speedo.png")

		
		bAllValid8 = hudMaskShader8 and radarTexture8 and maskTexture18

		if not bAllValid8 then
		else
			dxSetShaderValue( hudMaskShader8, "sPicTexture", radarTexture8 )
			dxSetShaderValue( hudMaskShader8, "sMaskTexture", maskTexture18 )
		end
		
        hudMaskShader9 = dxCreateShader("hud_mask.fx")
		radarTexture9 = dxCreateTexture("images/speedofeher.png")
		maskTexture19 = dxCreateTexture("images/speedo.png")

		
		bAllValid9 = hudMaskShader9 and radarTexture9 and maskTexture19

		if not bAllValid9 then
		else
			dxSetShaderValue( hudMaskShader9, "sPicTexture", radarTexture9 )
			dxSetShaderValue( hudMaskShader9, "sMaskTexture", maskTexture19 )
		end
	end
)

local x, y = guiGetScreenSize()
local smothedRotation = 0

myFont = dxCreateFont( "font1.ttf", 30 )  
myFont1 = dxCreateFont( "font.ttf", 30 )  
myFont2 = dxCreateFont( "font1.ttf", 9.5 )  
myFont3 = dxCreateFont( "GOTHIC.ttf", 10 ) 
myFont5 = dxCreateFont( "GOTHIC.ttf", 11 )
myFont4 = dxCreateFont( "GOTHIC.ttf", 12 ) 

addEventHandler( "onClientRender", root,
	function()
		if getElementData(getLocalPlayer(), "nowSpeedo") == true then
			if not getElementData(getLocalPlayer(),"disAll") then
				if not bAllValid then return end
				dxSetShaderValue( hudMaskShader, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader2, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader3, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader4, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader5, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader6, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader7, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader8, "gUVPosition", 0,0 )
				dxSetShaderValue( hudMaskShader9, "gUVPosition", 0,0 )
				local zoom = 1
				dxSetShaderValue( hudMaskShader, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader2, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader3, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader4, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader5, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader6, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader7, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader8, "gUVScale", 1/zoom, 1/zoom )
				dxSetShaderValue( hudMaskShader9, "gUVScale", 1/zoom, 1/zoom )
				
				if isPedInVehicle(getLocalPlayer())then 
					local speed = getElementSpeed(getPedOccupiedVehicle(getLocalPlayer()), "kmh")
					local veh = getElementSpeed(getPedOccupiedVehicle(getLocalPlayer()), "kmh")
					if not veh then return end
					if not speed then return end
					local rot = math.floor(((257/9800)* getVehicleRPM(getPedOccupiedVehicle(getLocalPlayer()))) + 0.5)
				   if (smothedRotation < rot) then
						smothedRotation = smothedRotation + 2.5
					end
					if (smothedRotation > rot) then
						smothedRotation = smothedRotation - 2.5
					end
					
						if (0 - (smothedRotation/57)) > -0.5 then
							dxSetShaderValue( hudMaskShader, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader, "gUVRotAngle", 0)
						end
						if (0 - (smothedRotation/57)) > -1.09 then
							dxSetShaderValue( hudMaskShader2, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader2, "gUVRotAngle", 5.745 )
						end
						if (0 - (smothedRotation/57)) > -1.58 then
							dxSetShaderValue( hudMaskShader3, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader3, "gUVRotAngle", 11.49 )
						end
						if (0 - (smothedRotation/57)) > -2.18 then
							dxSetShaderValue( hudMaskShader4, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader4, "gUVRotAngle", 17.235 )
						end
						
						if (0 - (smothedRotation/57)) > -2.68 then
							dxSetShaderValue( hudMaskShader5, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader5, "gUVRotAngle", 22.98 )
						end
						
						if (0 - (smothedRotation/57)) > -3.245 then
							dxSetShaderValue( hudMaskShader6, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader6, "gUVRotAngle", 28.725 )
						end
						
						if (0 - (smothedRotation/57)) > -3.545 then
							dxSetShaderValue( hudMaskShader7, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader7, "gUVRotAngle", 34.705 )
						end
						
						if (0 - (smothedRotation/57)) > -4.04 then
							dxSetShaderValue( hudMaskShader8, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader8, "gUVRotAngle", 34.16 )
						end
						
						if (0 - (smothedRotation/57)) > -4.54 then
							dxSetShaderValue( hudMaskShader9, "gUVRotAngle", 0 - (smothedRotation/57) - 5.745 )
						else
							dxSetShaderValue( hudMaskShader9, "gUVRotAngle", 33.7 )
						end
						
						
						LineBig = dxDrawImage( x - 275, y - 260, 250, 250, "images/f_big.png", Rotate2,0,0,tocolor(35,35,35,150))
						dx = dxDrawImage( x - 265, y - 260, 230, 230, "images/speedoteljes1.png", 0,0,0, tocolor(0,0,0,155) )
						-- LineSmall = dxDrawImage( x - 330, y - 325, 320, 320, "images/frame_small.png", Rotate,0,0, tocolor(0,255,50,255) )
						--LineSmall = dxDrawImage( x - 305, y - 300, 300, 300, "images/f_small.png", Rotate,0,0, tocolor(10,10,10,255) )
						-- LineMid = dxDrawImage( x - 330, y - 325, 320, 320, "images/frame_mid.png", 0,0,0, tocolor(0,255,50,255) )
						LineMid = dxDrawImage( x - 265, y - 260, 230, 230, "images/f_mid.png", 0,0,0, tocolor(10,10,10,255) )
						-- LineBig = dxDrawImage( x - 330, y - 325, 320, 320, "images/frame_big.png", Rotate2,0,0, tocolor(0,255,50,255) )
						--dxDrawImage( x - 258, y - 260-1, 238, 241, "images/orange2.png", Rotate,0,0, tocolor(255,255,255,255) )
						--dx1 = dxDrawImage( x - 255, y - 260, 300, 300, "images/orange2.png", Rotate, tocolor(255,255,255,255) )
						
						
						-- Local KM yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy
						--dxDrawImage( x - 105, y - 155, 27, 27, "images/kadrdande.png", 0,0,0, tocolor(255,255,255,255) )
						local vehicle = getPedOccupiedVehicle( getLocalPlayer() )
						local maxSpeed = getVehicleHandling(vehicle).maxVelocity
						nowBenzin1 = tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel")) or 0
						dxDrawColorText("km/h", x - 125 + 10, y - 200, 100, 100, tocolor(255,255,255,255), 1, myFont3)
						dxDrawColorText(getFormatSpeed(speed), x - 195 + 10, y - 230, 100, 100, tocolor(255,0,0,200), 1, myFont)
						dxDrawText(maxSpeed, x - 115, y - 180, 100, 100, tocolor(255,0,0,150), 1, myFont5)
						dxDrawText("Max Speed:", x - 185, y - 180, 50, 100, tocolor(255,255,255,255), 1,myFont5)
						if getVehicleEngineState(getPedOccupiedVehicle(getLocalPlayer())) == true then
							if math.floor(nowBenzin1) >= 50 then
								dxDrawText(math.floor(nowBenzin1).."", x -217, y -180, 170, 300,tocolor(0,255,0),1.3,myFont2)
							elseif math.floor(nowBenzin1) >= 11 and math.floor(nowBenzin1) <= 49 then
								dxDrawText(math.floor(nowBenzin1).."", x -215, y -180, 170, 300,tocolor(255,255,0),1.3,myFont2)
							elseif math.floor(nowBenzin1) <= 10 then
								dxDrawText(math.floor(nowBenzin1).."", x -215, y -180, 170, 300,tocolor(255,0,0),1.3,myFont2)
							end
						end
function getFormatGear()
    local gear = getVehicleCurrentGear(getPedOccupiedVehicle(getLocalPlayer()))
    local rear = "R"
	local neutral = "N"
    if (gear > 0) then 
        return gear
    else
        return rear
    end
end
-- нетральная передача
function getFormatNeutral()
	local neutral = "N"
	return neutral
end
                        if ( speed == 0 ) then
			            dxDrawText(""..getFormatNeutral().."", x -210, y -207, 170, 300,tocolor ( 255,255,255 ),1.3,myFont2)
		                else
			            dxDrawText(""..getFormatGear().."", x -210, y -207, 170, 300,tocolor ( 0,255,0,255 ),1.3,myFont2)
		                end
						if getVehicleEngineState(getPedOccupiedVehicle(getLocalPlayer())) == true then
							dxDrawImage( x - 295 + 10, y - 155, 190, 188, "images/engine.png", 0,0,0, tocolor(0,255,0,255) )
						else
							dxDrawImage( x - 295 + 10, y - 155, 190, 188, "images/engine.png", 0,0,0, tocolor(255,255,255,255) )
						end 
						if isVehicleLocked(getPedOccupiedVehicle(getLocalPlayer())) then
							dxDrawImage( x - 215 + 10, y - 95, 39, 37, "images/lock.png", 0,0,0, tocolor(255,0,0,175) )
						else
							dxDrawImage( x - 215 + 10, y - 95, 35, 33, "images/unlock.png", 0,0,0, tocolor(255,255,255,255) )
						end
						if getVehicleOverrideLights(getPedOccupiedVehicle(getLocalPlayer())) == 2 then
							dxDrawImage( x - 175 + 10, y - 90, 30, 34, "images/light.png", 0,0,0, tocolor(0,255,0,255))
						else
							dxDrawImage( x - 175 + 10, y - 90, 30, 34, "images/light.png", 0,0,0, tocolor(255,255,255,200) )
						end
						if getElementData(getLocalPlayer(),"kamarband") == true then
							dxDrawImage( x - 135 + 10, y - 90, 24, 22, "images/belt.png", 0,0,0, tocolor(0,255,0,255) )
						else
							dxDrawImage( x - 135 + 10, y - 90, 24, 22, "images/belt.png", 0,0,0, tocolor(255,255,255,255) )
						end
						if getElementData(getPedOccupiedVehicle(getLocalPlayer()), "dasti") == true then
							dxDrawImage( x - 110 + 10, y - 110, 30, 30, "images/handbrake.png", 0,0,0, tocolor(255,0,0,200) )
						else
							dxDrawImage( x - 110 + 10, y - 110, 30, 30, "images/handbrake.png", 0,0,0, tocolor(255,255,255,255) )
						end
						if not getElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel") then
							setElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel", 100)
						else
						
						
						
							--[[local nowBenzin = tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel"))
							dxDrawImage( x - 226, y - 22, 22, 19, "images/benzin.png", 0,0,0, tocolor(2,153,0,255) )
							if nowBenzin >= 0 and nowBenzin < 5 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,0,0,200) )
							elseif nowBenzin >= 5 and nowBenzin < 10 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,25,0,200) )
							elseif nowBenzin >= 10 and nowBenzin < 15 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,50,0,200) )
							elseif nowBenzin >= 15 and nowBenzin < 20 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,75,0,200) )
							elseif nowBenzin >= 20 and nowBenzin < 25 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,100,0,200) )
							elseif nowBenzin >= 25 and nowBenzin < 30 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,125,0,200) )
							elseif nowBenzin >= 30 and nowBenzin < 35 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,150,0,200) )
							elseif nowBenzin >= 35 and nowBenzin < 40 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,175,0,200) )
							elseif nowBenzin >= 40 and nowBenzin < 45 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,200,0,200) )
							elseif nowBenzin >= 45 and nowBenzin < 50 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,225,0,200) )
							elseif nowBenzin >= 50 and nowBenzin < 55 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(255,255,0,200) )
							elseif nowBenzin >= 55 and nowBenzin < 60 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(225,255,0,200) )
							elseif nowBenzin >= 60 and nowBenzin < 65 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(200,240,0,200) )
							elseif nowBenzin >= 65 and nowBenzin < 70 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(175,255,0,200) )
							elseif nowBenzin >= 70 and nowBenzin < 75 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(150,255,0,200) )
							elseif nowBenzin >= 75 and nowBenzin < 80 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(125,255,0,200) )
							elseif nowBenzin >= 80 and nowBenzin < 85 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(100,255,0,200) )
							elseif nowBenzin >= 85 and nowBenzin < 90 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(75,255,0,200) )
							elseif nowBenzin >= 90 and nowBenzin < 95 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(50,255,0,200) )
							elseif nowBenzin >= 90 then
								
								dxDrawImage( x - 200, y - 18.5, nowBenzin, 14, "images/dot.png", 0,0,0, tocolor(25,255,0,200) )
							end]]
						end
						--dxDrawImage( x - 240, y - 215, 210, 210, "images/speedonyil.png", smothedRotation,0,0, tocolor(217,0,0,200) )
			end
			end
		end
    end
)

function getVehicleRPM(vehicle)
local vehicleRPM = 0
    if (vehicle) then  
        if (getVehicleEngineState(vehicle) == true) then
            if getVehicleCurrentGear(vehicle) > 0 then             
                vehicleRPM = math.floor(((getElementSpeed(vehicle, "kmh")/getVehicleCurrentGear(vehicle))*144) + 0.5) 
                if (vehicleRPM < 650) then
                    vehicleRPM = math.random(650, 750)
                elseif (vehicleRPM >= 9800) then
                    vehicleRPM = math.random(9800, 9900)
                end
            else
                vehicleRPM = math.floor((getElementSpeed(vehicle, "kmh")*100) + 0.5)
                if (vehicleRPM < 650) then
                    vehicleRPM = math.random(650, 750)
                elseif (vehicleRPM >= 9800) then
                    vehicleRPM = math.random(9800, 9900)
                end
            end
        else
            vehicleRPM = 0
        end
        return tonumber(vehicleRPM)
    else
        return 0
    end
end
function getFormatSpeed(unit)
    if unit < 10 then
        unit = "#55555500#FFFFFF" .. unit
    elseif unit < 100 then
        unit = "#5555550#FFFFFF" .. unit
    elseif unit >= 1000 then
        unit = "999"
	elseif unit > 99 then
		unit = tostring(unit)
    end
    return unit
end
function getFormatGear()
    local gear = getVehicleCurrentGear(getPedOccupiedVehicle(getLocalPlayer()))
    local rear = "R"
	local neutral = "N"
    if (gear > 0) then 
        return gear
    else
        return rear
    end
end
function getElementSpeed(element,unit)
    if (unit == nil) then unit = 0 end
    if (isElement(element)) then
        local x,y,z = getElementVelocity(element)
        if (unit=="mph" or unit==1 or unit =='1') then
            return math.floor((x^2 + y^2 + z^2) ^ 0.5 * 100)
        else
            return math.floor((x^2 + y^2 + z^2) ^ 0.5 * 100 * 1.609344)
        end
    else
        return false
    end
end

function dxDrawColorText(str, ax, ay, bx, by, color, scale, font, alignX, alignY)
  bx, by, color, scale, font = bx or ax, by or ay, color or tocolor(255,255,255,255), scale or 1, font or "default"
  if alignX then
    if alignX == "center" then
      ax = ax + (bx - ax - dxGetTextWidth(str:gsub("#%x%x%x%x%x%x",""), scale, font))/2
    elseif alignX == "right" then
      ax = bx - dxGetTextWidth(str:gsub("#%x%x%x%x%x%x",""), scale, font)
    end
  end
  if alignY then
    if alignY == "center" then
      ay = ay + (by - ay - dxGetFontHeight(scale, font))/2
    elseif alignY == "bottom" then
      ay = by - dxGetFontHeight(scale, font)
    end
  end
   local clip = false
   if dxGetTextWidth(str:gsub("#%x%x%x%x%x%x","")) > bx then clip = true end
  local alpha = string.format("%08X", color):sub(1,2)
  local pat = "(.-)#(%x%x%x%x%x%x)"
  local s, e, cap, col = str:find(pat, 1)
  local last = 1
  local text = ""
  local broke = false
  while s do
    if cap == "" and col then color = tocolor(getColorFromString("#"..col..alpha)) end
    if s ~= 1 or cap ~= "" then
      local w = dxGetTextWidth(cap, scale, font)
           if clip then
                local text_ = ""
                 for i = 1,string.len(cap) do
                  if dxGetTextWidth(text,scale,font) < bx then
                  text = text..""..string.sub(cap,i,i)
                  text_ = text_..""..string.sub(cap,i,i)
                  else
                  broke = true
                   break
                  end
                 end
                 cap = text_
                end
      dxDrawText(cap, ax, ay, ax + w, by, color, scale, font)
      ax = ax + w
      color = tocolor(getColorFromString("#"..col..alpha))
    end
    last = e + 1
    s, e, cap, col = str:find(pat, last)
  end
  if last <= #str and not broke then
    cap = str:sub(last)
                   if clip then
                local text_ = ""
                 for i = 1,string.len(cap) do
                  if dxGetTextWidth(text,scale,font) < bx then
                  text = text..""..string.sub(cap,i,i)
                  text_ = text_..""..string.sub(cap,i,i)
                  else
                  broke = true
                   break
                  end
                 end
                 cap = text_
                end
    dxDrawText(cap, ax, ay, ax + dxGetTextWidth(cap, scale, font), by, color, scale, font)
  end
end

function hou_cirwindow(hou_x, hou_y, hou_sx, hou_sy, color)
	dxDrawRectangle ( hou_x + 5, hou_y, hou_sx - 10, 1, color )
	dxDrawRectangle ( hou_x + 3, hou_y + 1, hou_sx - 6, 1, color )
	dxDrawRectangle ( hou_x + 2, hou_y + 2, hou_sx - 4, 1, color )
	dxDrawRectangle ( hou_x + 1, hou_y + 3, hou_sx - 2, 2, color )
	dxDrawRectangle ( hou_x, hou_y + 5, hou_sx, 1, color )
	
	dxDrawRectangle ( hou_x, hou_y + 6, hou_sx, hou_sy - 11, color )
	
	dxDrawRectangle ( hou_x + 5, hou_y + hou_sy, hou_sx - 10, 1, color )
	dxDrawRectangle ( hou_x + 3, hou_y + hou_sy - 1, hou_sx - 6, 1, color )
	dxDrawRectangle ( hou_x + 2, hou_y + hou_sy - 2, hou_sx - 4, 1, color )
	dxDrawRectangle ( hou_x + 1, hou_y + hou_sy - 4, hou_sx - 2, 2, color )
	dxDrawRectangle ( hou_x, hou_y + hou_sy - 5, hou_sx, 1, color )
	
	dxDrawRectangle ( hou_x + 5, hou_y, hou_sx - 10, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 3, hou_y + 1, 2, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 2, hou_y + 2, 1, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 1, hou_y + 3, 1, 2, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x, hou_y + 5, 1, 1, tocolor(0,0,0,255) )
			
	dxDrawRectangle ( hou_x, hou_y + 6, 1, hou_sy - 11, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 1, hou_y + 6, 1, hou_sy - 11, tocolor(0,0,0,255) )
			
	dxDrawRectangle ( hou_x + hou_sx - 5, hou_y + 1, 2, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 3, hou_y + 2, 1, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 2, hou_y + 3, 1, 2, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 1, hou_y + 5, 1, 1, tocolor(0,0,0,255) )
			
	dxDrawRectangle ( hou_x + 5, hou_y + hou_sy, hou_sx - 10, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 3, hou_y + hou_sy - 1, 2, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 2, hou_y + hou_sy - 2, 1, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + 1, hou_y + hou_sy - 4, 1, 2, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x, hou_y + hou_sy - 5, 1, 1, tocolor(0,0,0,255) )
			
	dxDrawRectangle ( hou_x + hou_sx - 5, hou_y + hou_sy - 1, 2, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 3, hou_y + hou_sy - 2, 1, 1, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 2, hou_y + hou_sy - 4, 1, 2, tocolor(0,0,0,255) )
	dxDrawRectangle ( hou_x + hou_sx - 1, hou_y + hou_sy - 5, 1, 1, tocolor(0,0,0,255) )
end

bindKey ("n", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(getLocalPlayer())
		local id = getElementModel(veh)
		if id ~= "481" then
			if getElementData(getLocalPlayer(),"kamarband") == true then

				triggerServerEvent("beband", getLocalPlayer())
			else
				triggerServerEvent("bazkon", getLocalPlayer())
				
			end
		end
	end
end
)

-- For Kamarband bastan --#zezaw
addEvent("PlayKamarbandClose", true)
addEventHandler("PlayKamarbandClose",root,
function ()
	belt_close = playSound("sound/belt_close.mp3",false)
	setSoundVolume(belt_close,1)
end
)
-- For Raha Kardan Kamarband --#zezaw
addEvent("PlayKamarbandOpen", true)
addEventHandler("PlayKamarbandOpen",root,
function ()
	belt_open = playSound("sound/belt_open.mp3",false)
	setSoundVolume(belt_open,1)
end
)

bindKey ("3", "down",
function()
	if isPedInVehicle (localPlayer) then
		local seat = getPedOccupiedVehicleSeat (getLocalPlayer())
		if tonumber(seat) == 0 then
			if getElementData(getPedOccupiedVehicle(getLocalPlayer()), "dasti") == true then
				triggerServerEvent("Dasti", getLocalPlayer())
			else
				triggerServerEvent("Dasti", getLocalPlayer())
			end
		end
	end
end
)


-- For Dasti --#zezaw
addEvent("PlayFalse", true)
addEventHandler("PlayFalse",root,
function ()
	brake_false = playSound("sound/brake_false.mp3",false)
	setSoundVolume(brake_false,1)
end
)
-- For Raha Kardan Dasti --#zezaw
addEvent("PlayTrue", true)
addEventHandler("PlayTrue",root,
function ()
	brake_true = playSound("sound/brake_true.mp3",false)
	setSoundVolume(brake_true,1)
end
)


addEventHandler("onClientVehicleExit", getRootElement(),
    function(thePlayer, seat)
		if (thePlayer == localPlayer and seat == 0) then
			local hisSeat = getPedOccupiedVehicleSeat(localPlayer)
			if hisSeat == 0 then
				setCruiseControlState(false)
			end
        end
    end
)


local onPlayingSound = nil
function fillsoundstart(root)
	if root == getLocalPlayer() then
		if onPlayingSound == nil then
			sound = playSound("sound/fuel_operation.mp3",true)
			setSoundVolume(sound,2)
			onPlayingSound = true
		end
	end
end
addEvent("fillsoundstart",true)
addEventHandler("fillsoundstart", getRootElement(), fillsoundstart)

function fillsoundstop(root)
	if root == getLocalPlayer() then
		if onPlayingSound == true then
			if sound then stopSound( sound ) end
			onPlayingSound = nil
			--secsound = playSound("sound/refill_start.mp3",false)
			--setSoundVolume(secsound,0.5)
		end
	end
end
addEvent("fillsoundstop",true)
addEventHandler("fillsoundstop", getRootElement(), fillsoundstop)



----MY Scripts
----Harekat , 0 = Khamosh , 1 = Roshan , nil = null
Harekat = false
-- function Bind(key) 
--     if (key == 'num_add') then 
-- 		if getVehicleEngineState(getPedOccupiedVehicle(getLocalPlayer())) == false then
--         	Harekat = 1
-- 			outputChatBox("ss")
-- 		elseif getVehicleEngineState(getPedOccupiedVehicle(getLocalPlayer())) == true then
-- 			Harekat = 0 
-- 		else 
-- 			return
-- 		end
-- 	end
       
     
    
-- end
-- bindKey('num_add', 'down', Bind) 
-- bindKey('num_sub', 'down', Bind) 
Rotate = 0
Rotate2 = 0

