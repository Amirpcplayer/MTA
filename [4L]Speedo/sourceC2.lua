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

-----------------------------------------------------------------------------------
-- Rigel Secound TRY (Ez :))) )
-----------------------------------------------------------------------------------

local x, y = guiGetScreenSize()
local smothedRotation = 0

myFont = dxCreateFont( "font1.ttf", 17 )  
myFont1 = dxCreateFont( "font.ttf", 30 )  
myFont2 = dxCreateFont( "font1.ttf", 9.5 )  
myFont3 = dxCreateFont( "GOTHIC.ttf", 10 ) 
myFont5 = dxCreateFont( "GOTHIC.ttf", 9 )
myFont4 = dxCreateFont( "GOTHIC.ttf", 12 ) 

addEventHandler( "onClientRender", root,
	function()
		if getElementData(getLocalPlayer(), "nowSpeedo") == true then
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
					local km = (tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()),"vMove")) == 0 and 1 or tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()),"vMove"))) or 0 
					if getElementData(getPedOccupiedVehicle(getLocalPlayer()),"owner") then 
						local km = (tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()),"vMove")) == 0 and 1 or tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()),"vMove"))) or 0 
					
						local cspeed = getElementSpeed(getPedOccupiedVehicle(getLocalPlayer())) or 0
						km = tonumber(km) + (tonumber(cspeed)/50000)
						setElementData(getPedOccupiedVehicle(getLocalPlayer()),"vMove",km)
					end
						km = math.round(km,1)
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
						
						if tonumber(getElementData(getLocalPlayer(), "nowTheme")) == 0 then
							dxDrawImage( x - 255, y - 260, 240, 240, "images/speedoteljes1.png", 0,0,0, tocolor(255,255,255,255) )
						elseif tonumber(getElementData(getLocalPlayer(), "nowTheme")) == 1 then
							dxDrawImage( x - 255, y - 260, 240, 240, "images/speedoteljes.png", 0,0,0, tocolor(255,255,255,255) )
						elseif tonumber(getElementData(getLocalPlayer(), "nowTheme")) == 2 then
							dxDrawImage( x - 255, y - 260, 240, 240, "images/speedoteljes2.png", 0,0,0, tocolor(255,255,255,255) )
						elseif tonumber(getElementData(getLocalPlayer(), "nowTheme")) == 3 then
							dxDrawImage( x - 255, y - 260, 240, 240, "images/speedoteljes3.png", 0,0,0, tocolor(255,255,255,255) )
						end
						-- Local KM yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy
						dxDrawImage( x - 115, y - 122, 27, 27, "images/kadrdande.png", 0,0,0, tocolor(255,255,255,255) )
						local vehicle = getPedOccupiedVehicle( getLocalPlayer() )
						local maxSpeed = getVehicleHandling(vehicle).maxVelocity
						dxDrawColorText("km/h", x - 152, y - 143, 100, 100, tocolor(255,255,255,100), 1, myFont3)
						dxDrawColorText(getFormatSpeed(speed), x - 153, y - 168, 100, 100, tocolor(255,255,255,255), 1, myFont)
						dxDrawText(maxSpeed, x - 110, y - 70, 100, 100, tocolor(255,255,255,150), 1, myFont5)
						dxDrawText("Max Speed:", x - 177, y - 70, 50, 100, tocolor(255,255,255,100), 1,myFont5)
						if getElementData(getPedOccupiedVehicle(getLocalPlayer()),"owner") then
							dxDrawText("Km "..km.."", x - 157, y - 95, 50, 100, tocolor(0,255,0,100), 1,myFont5)
						end
						--myFont32 = dxCreateFont( "GOTHIC.ttf", 9.5 ) 
						-- передачи и задняя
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
			            dxDrawText(getFormatNeutral().."", x -108, y -119, 170, 300,tocolor ( 18,141,16 ),1,myFont4)
		                else
			            dxDrawText(getFormatGear().."", x -107, y -119, 170, 300,tocolor ( 18,141,16 ),1,myFont4)
		                end
						if getVehicleEngineState(getPedOccupiedVehicle(getLocalPlayer())) == true then
							dxDrawImage( x - 255, y - 94, 190, 188, "images/engine.png", 0,0,0, tocolor(65,200,130,150) )
						else
							dxDrawImage( x - 255, y - 94, 190, 188, "images/engine.png", 0,0,0, tocolor(255,0,0,150) )
						end 
						if isVehicleLocked(getPedOccupiedVehicle(getLocalPlayer())) then
							dxDrawImage( x - 180, y - 51, 39, 37, "images/lock.png", 0,0,0, tocolor(255, 0, 0,150) )
						else
							dxDrawImage( x - 178, y - 49, 35, 33, "images/unlock.png", 0,0,0, tocolor(184, 180, 180,60) )
						end
						if getVehicleOverrideLights(getPedOccupiedVehicle(getLocalPlayer())) == 2 then
							dxDrawImage( x - 151, y - 51, 30, 34, "images/light.png", 0,0,0, tocolor(65,200,130,150) )
						else
							dxDrawImage( x - 151, y - 51, 30, 34, "images/light.png", 0,0,0, tocolor(100,100,100,150) )
						end
						if getElementData(getLocalPlayer(),"kamarband") == true then
							dxDrawImage( x - 123, y - 46, 24, 22, "images/belt.png", 0,0,0, tocolor(65,200,130,150) )
						else
							dxDrawImage( x - 123, y - 46, 24, 22, "images/belt.png", 0,0,0, tocolor(255,0,0,150) )
						end
						if getElementData(getPedOccupiedVehicle(getLocalPlayer()), "dasti") == true then
							dxDrawImage( x - 101, y - 49, 30, 30, "images/handbrake.png", 0,0,0, tocolor(255,0,0,150) )
						else
							dxDrawImage( x - 101, y - 49, 30, 30, "images/handbrake.png", 0,0,0, tocolor(100,100,100,150) )
						end
						if not getElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel") then
							setElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel", 100)
						else
						
						
						
							local nowBenzin = tonumber(getElementData(getPedOccupiedVehicle(getLocalPlayer()), "fuel"))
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
							end
						end
						dxDrawImage( x - 240, y - 215, 210, 210, "images/speedonyil.png", smothedRotation,0,0, tocolor(217,0,0,200) )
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
--Added Some Misc ... (Rigel: #Ez)
bindKey ("1", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(getLocalPlayer())
		local id = getElementModel(veh)
		if id ~= "481" then
			---local engineSound = playSound("sound/engine.mp3")
			----setSoundVolume(engineSound,2)
			triggerServerEvent("roshanKon", getLocalPlayer())
		end
	else
		--outputChatBox("#ff0000Shoma Piade ied!",0, 200, 100, true)
	end
end
)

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

-- For Kamarband bastan --#VeCtoR
addEvent("PlayKamarbandClose", true)
addEventHandler("PlayKamarbandClose",root,
function ()
	belt_close = playSound("sound/belt_close.mp3",false)
	setSoundVolume(belt_close,1)
end
)
-- For Raha Kardan Kamarband --#VeCtoR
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
-- For Dasti --#VeCtoR
addEvent("PlayFalse", true)
addEventHandler("PlayFalse",root,
function ()
	brake_false = playSound("sound/brake_false.mp3",false)
	setSoundVolume(brake_false,1)
end
)
-- For Raha Kardan Dasti --#VeCtoR
addEvent("PlayTrue", true)
addEventHandler("PlayTrue",root,
function ()
	brake_true = playSound("sound/brake_true.mp3",false)
	setSoundVolume(brake_true,1)
end
)

bindKey ("j", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(localPlayer)
		local id = getElementModel(veh)
		triggerServerEvent("kapoot", getLocalPlayer())
	end
end
)

bindKey ("k", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(localPlayer)
		local id = getElementModel(veh)
		triggerServerEvent("sandoq", getLocalPlayer())
	end
end
)

bindKey ("i", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(localPlayer)
		local id = getElementModel(veh)
		triggerServerEvent("shagerd", getLocalPlayer())
	end
end
)

bindKey ("5", "down",
function()
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(localPlayer)
		local id = getElementModel(veh)
		triggerServerEvent("cheraq", getLocalPlayer())
	else
		--
	end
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