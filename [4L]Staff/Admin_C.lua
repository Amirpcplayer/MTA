engineImportTXD(engineLoadTXD("Skins/217.txd"),217)
engineReplaceModel(engineLoadDFF("Skins/217.dff",0),217)
notfSys = exports["[4L]Notification"]

-- state variables
local speed = 0
local strafespeed = 0
local rotX, rotY = 0,0
local velocityX, velocityY, velocityZ

addEventHandler("onClientResourceStart", getResourceRootElement(),
function()
	guiSetInputMode("no_binds_when_editing") --Calls guiSetInputMode once and for all to not have to handle binds state dynamically
end)

function Alarm(root)
	if ( root == getLocalPlayer() ) then
		playSound("Files/Alarm.mp3",false)
		--playSound3D("Alarm.mp3",-2242.4899902344,2032.3327636719,2, true)
	end
end
addEvent("Alarm",true)
addEventHandler("Alarm", root, Alarm)

function soundee(root)
	if ( root == getLocalPlayer() ) then
		playSound("Files/sound.mp3",false)
		--playSound3D("soundee.mp3",-2242.4899902344,2032.3327636719,2, true)
	end
end
addEvent("soundee",true)
addEventHandler("soundee", root, soundee)

-- configurable parameters
local options = {
	invertMouseLook = false,
	normalMaxSpeed = 2,
	slowMaxSpeed = 0.05,
	fastMaxSpeed = 10,
	smoothMovement = true,
	acceleration = 0.3,
	decceleration = 0.15,
	mouseSensitivity = 0.05,
	maxYAngle = 188,
	key_fastMove = "lshift",
	key_slowMove = "lalt",
	key_forward = "w",
	key_backward = "s",
	key_left = "a",
	key_right = "d"
}

local mouseFrameDelay = 0

local rootElement = getRootElement()
local localPlayer = getLocalPlayer()

local getKeyState = getKeyState
do
	local mta_getKeyState = getKeyState
	function getKeyState(key)
		if isMTAWindowActive() then
			return false
		else
			return mta_getKeyState(key)
		end
	end
end

-- PRIVATE

local function freecamFrame ()
	-- work out an angle in radians based on the number of pixels the cursor has moved (ever)
	local cameraAngleX = rotX
	local cameraAngleY = rotY

	local freeModeAngleZ = math.sin(cameraAngleY)
	local freeModeAngleY = math.cos(cameraAngleY) * math.cos(cameraAngleX)
	local freeModeAngleX = math.cos(cameraAngleY) * math.sin(cameraAngleX)
	local camPosX, camPosY, camPosZ = getCameraMatrix()

	-- calculate a target based on the current position and an offset based on the angle
	local camTargetX = camPosX + freeModeAngleX * 100
	local camTargetY = camPosY + freeModeAngleY * 100
	local camTargetZ = camPosZ + freeModeAngleZ * 100

	-- Calculate what the maximum speed that the camera should be able to move at.
	local mspeed = options.normalMaxSpeed
	if getKeyState ( options.key_fastMove ) then
		mspeed = options.fastMaxSpeed
	elseif getKeyState ( options.key_slowMove ) then
		mspeed = options.slowMaxSpeed
	end
	
	if options.smoothMovement then
		local acceleration = options.acceleration
		local decceleration = options.decceleration
	
		-- Check to see if the forwards/backwards keys are pressed
		local speedKeyPressed = false
		if getKeyState ( options.key_forward ) then
			speed = speed + acceleration 
			speedKeyPressed = true
		end
		if getKeyState ( options.key_backward ) then
			speed = speed - acceleration 
			speedKeyPressed = true
		end

		-- Check to see if the strafe keys are pressed
		local strafeSpeedKeyPressed = false
		if getKeyState ( options.key_right ) then
			if strafespeed > 0 then -- for instance response
				strafespeed = 0
			end
			strafespeed = strafespeed - acceleration / 2
			strafeSpeedKeyPressed = true
		end
		if getKeyState ( options.key_left ) then
			if strafespeed < 0 then -- for instance response
				strafespeed = 0
			end
			strafespeed = strafespeed + acceleration / 2
			strafeSpeedKeyPressed = true
		end

		-- If no forwards/backwards keys were pressed, then gradually slow down the movement towards 0
		if speedKeyPressed ~= true then
			if speed > 0 then
				speed = speed - decceleration
			elseif speed < 0 then
				speed = speed + decceleration
			end
		end

		-- If no strafe keys were pressed, then gradually slow down the movement towards 0
		if strafeSpeedKeyPressed ~= true then
			if strafespeed > 0 then
				strafespeed = strafespeed - decceleration
			elseif strafespeed < 0 then
				strafespeed = strafespeed + decceleration
			end
		end

		-- Check the ranges of values - set the speed to 0 if its very close to 0 (stops jittering), and limit to the maximum speed
		if speed > -decceleration and speed < decceleration then
			speed = 0
		elseif speed > mspeed then
			speed = mspeed
		elseif speed < -mspeed then
			speed = -mspeed
		end
	 
		if strafespeed > -(acceleration / 2) and strafespeed < (acceleration / 2) then
			strafespeed = 0
		elseif strafespeed > mspeed then
			strafespeed = mspeed
		elseif strafespeed < -mspeed then
			strafespeed = -mspeed
		end
	else
		speed = 0
		strafespeed = 0
		if getKeyState ( options.key_forward ) then speed = mspeed end
		if getKeyState ( options.key_backward ) then speed = -mspeed end
		if getKeyState ( options.key_left ) then strafespeed = mspeed end
		if getKeyState ( options.key_right ) then strafespeed = -mspeed end
	end

	-- Work out the distance between the target and the camera (should be 100 units)
	local camAngleX = camPosX - camTargetX
	local camAngleY = camPosY - camTargetY
	local camAngleZ = 0 -- we ignore this otherwise our vertical angle affects how fast you can strafe

	-- Calulcate the length of the vector
	local angleLength = math.sqrt(camAngleX*camAngleX+camAngleY*camAngleY+camAngleZ*camAngleZ)

	-- Normalize the vector, ignoring the Z axis, as the camera is stuck to the XY plane (it can't roll)
	local camNormalizedAngleX = camAngleX / angleLength
	local camNormalizedAngleY = camAngleY / angleLength
	local camNormalizedAngleZ = 0

	-- We use this as our rotation vector
	local normalAngleX = 0
	local normalAngleY = 0
	local normalAngleZ = 1

	-- Perform a cross product with the rotation vector and the normalzied angle
	local normalX = (camNormalizedAngleY * normalAngleZ - camNormalizedAngleZ * normalAngleY)
	local normalY = (camNormalizedAngleZ * normalAngleX - camNormalizedAngleX * normalAngleZ)
	local normalZ = (camNormalizedAngleX * normalAngleY - camNormalizedAngleY * normalAngleX)

	-- Update the camera position based on the forwards/backwards speed
	camPosX = camPosX + freeModeAngleX * speed
	camPosY = camPosY + freeModeAngleY * speed
	camPosZ = camPosZ + freeModeAngleZ * speed

	-- Update the camera position based on the strafe speed
	camPosX = camPosX + normalX * strafespeed
	camPosY = camPosY + normalY * strafespeed
	camPosZ = camPosZ + normalZ * strafespeed
	
	--Store the velocity
	velocityX = (freeModeAngleX * speed) + (normalX * strafespeed)
	velocityY = (freeModeAngleY * speed) + (normalY * strafespeed)
	velocityZ = (freeModeAngleZ * speed) + (normalZ * strafespeed)

	-- Update the target based on the new camera position (again, otherwise the camera kind of sways as the target is out by a frame)
	camTargetX = camPosX + freeModeAngleX * 100
	camTargetY = camPosY + freeModeAngleY * 100
	camTargetZ = camPosZ + freeModeAngleZ * 100

	-- Set the new camera position and target
	setElementPosition ( localPlayer, camPosX, camPosY, camPosZ )
	setCameraMatrix ( camPosX, camPosY, camPosZ, camTargetX, camTargetY, camTargetZ )
end

local function freecamMouse (cX,cY,aX,aY)
	--ignore mouse movement if the cursor or MTA window is on
	--and do not resume it until at least 5 frames after it is toggled off
	--(prevents cursor mousemove data from reaching this handler)
	if isCursorShowing() or isMTAWindowActive() then
		mouseFrameDelay = 5
		return
	elseif mouseFrameDelay > 0 then
		mouseFrameDelay = mouseFrameDelay - 1
		return
	end
	
	-- how far have we moved the mouse from the screen center?
	local width, height = guiGetScreenSize()
	aX = aX - width / 2 
	aY = aY - height / 2
	
	--invert the mouse look if specified
	if options.invertMouseLook then
		aY = -aY
	end
	
	rotX = rotX + aX * options.mouseSensitivity * 0.01745
	rotY = rotY - aY * options.mouseSensitivity * 0.01745
	
	local PI = math.pi
	if rotX > PI then
		rotX = rotX - 2 * PI
	elseif rotX < -PI then
		rotX = rotX + 2 * PI
	end
	
	if rotY > PI then
		rotY = rotY - 2 * PI
	elseif rotY < -PI then
		rotY = rotY + 2 * PI
	end
	-- limit the camera to stop it going too far up or down - PI/2 is the limit, but we can't let it quite reach that or it will lock up
	-- and strafeing will break entirely as the camera loses any concept of what is 'up'
	if rotY < -PI / 2.05 then
	   rotY = -PI / 2.05
	elseif rotY > PI / 2.05 then
		rotY = PI / 2.05
	end
end

-- PUBLIC

function getFreecamVelocity()
	return velocityX,velocityY,velocityZ
end

-- params: x, y, z  sets camera's position (optional)
function setFreecamEnabled (x, y, z)
	if (x and y and z) then
		setCameraMatrix ( camPosX, camPosY, camPosZ )
	end
	addEventHandler("onClientRender", rootElement, freecamFrame)
	addEventHandler("onClientCursorMove",rootElement, freecamMouse)
	
	return true
end

-- param:  dontChangeFixedMode  leaves toggleCameraFixedMode alone if true, disables it if false or nil (optional)
function setFreecamDisabled(dontChangeFixedMode)
	if removeEventHandler("onClientRender", rootElement, freecamFrame) then
		velocityX,velocityY,velocityZ = 0,0,0
		speed = 0
		strafespeed = 0
		removeEventHandler("onClientCursorMove",rootElement, freecamMouse)
		
		if not dontChangeFixedMode then
			setCameraTarget( localPlayer )
		end
		
		return true
	end
	return false
end

--[[
function getFreecamOption(theOption, value)
	return options[theOption]
end

function setFreecamOption(theOption, value)
	if options[theOption] ~= nil then
		options[theOption] = value
		return true
	else
		return false
	end
end
]]

addEvent("doSetFreecamEnabled", true)
addEventHandler("doSetFreecamEnabled", rootElement, setFreecamEnabled)

addEvent("doSetFreecamDisabled", true)
addEventHandler("doSetFreecamDisabled", rootElement, setFreecamDisabled)

--[[
addEvent("doSetFreecamOption", true)
addEventHandler("doSetFreecamOption", rootElement, setFreecamOption)
]]

addEventHandler( "onClientResourceStop", getResourceRootElement(), function() setFreecamDisabled() end)

function onClientPlayerWeaponFireFunc(weapon, ammo, ammoInClip, hitX, hitY, hitZ, hitElement)
    triggerServerEvent("showmeid:shottriggered",getLocalPlayer(),getLocalPlayer(),hitElement)
end
addEventHandler("onClientPlayerWeaponFire", getLocalPlayer(), onClientPlayerWeaponFireFunc)



EIBG = guiCreateWindow(0.39, 0.28, 0.23, 0.33, "", true)
guiWindowSetMovable(EIBG, false)
guiWindowSetSizable(EIBG, false)
guiSetAlpha(EIBG, 1.00)

SerialCheck = guiCreateCheckBox(0.04, 0.16, 0.45, 0.09, "Serial", false, true, EIBG)
NameCheck = guiCreateCheckBox(0.04, 0.25, 0.45, 0.09, "Name", false, true, EIBG)
SearchBox = guiCreateEdit(0.05, 0.45, 0.89, 0.10, "", true, EIBG)
EIClose = guiCreateButton(0.13, 0.67, 0.25, 0.13, "Close", true, EIBG)
EISearch = guiCreateButton(0.60, 0.67, 0.25, 0.13, "Search", true, EIBG)


InfoBG = guiCreateWindow(0.17, 0.17, 0.66, 0.66, "", true)
guiWindowSetMovable(InfoBG, false)
guiWindowSetSizable(InfoBG, false)
guiSetAlpha(InfoBG, 1.00)

InfoTabs = guiCreateTabPanel(0.01, 0.05, 0.98, 0.93, true, InfoBG)

InfoMain = guiCreateTab("Main", InfoTabs)

InfoVehicles = guiCreateTab("Vehicles", InfoTabs)
VehList = guiCreateGridList(0.02, 0.04, 0.96, 0.91, true, InfoVehicles)
guiGridListAddColumn(VehList, "Veh ID", 0.5)
guiGridListAddColumn(VehList, "Name", 0.5)



guiSetProperty(EIBG,"Visible","False")
guiSetProperty(InfoBG,"Visible","False")

addEvent("ShowInformationSelectionForAdmin",true)
addEventHandler("ShowInformationSelectionForAdmin",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		guiSetProperty(EIBG,"Visible","True")
		guiSetProperty(InfoBG,"Visible","False")
		showCursor(true)
	end
end)

addEvent("ShowInformationPageOfPlayer",true)
addEventHandler("ShowInformationPageOfPlayer",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		guiSetProperty(EIBG,"Visible","False")
		guiSetProperty(InfoBG,"Visible","True")
		showCursor(true)
		
		for i=1,31 do
			if datas[i] then
				guiSetProperty(datas[i],"Visible","False")
				datas[i] = nil
			end
		end
		lastXForData = 0.03

	end
end)

lastXForData = 0.03

datas = {}

addEvent("addValuesFromDBToClient",true)
addEventHandler("addValuesFromDBToClient",getLocalPlayer(),function(thePlayer,TheTable)
	if thePlayer == getLocalPlayer() then
		for i=1,#TheTable[thePlayer] do
			datas[i] = guiCreateLabel(0.01, lastXForData, 0.96, 0.04, TheTable[thePlayer][i], true, InfoMain)
			guiSetFont(datas[i], "default-bold-small")
			lastXForData = lastXForData + 0.03
		end
	end
end)

Characters = {
{"a"},{"b"},{"c"},{"d"},{"e"},{"f"},{"g"},{"h"},{"i"},{"j"},{"k"},{"l"},
{"m"},{"n"},{"o"},{"p"},{"q"},{"r"},{"s"},{"t"},{"u"},{"v"},{"w"},{"x"},
{"y"},{"z"},{"1"},{"2"},{"3"},{"4"},{"5"},{"6"},{"7"},{"8"},{"9"},{"0"},
}

function IsRealText(Text)
	TheResult = false
	for I,V in ipairs(Characters) do
		if string.find(string.lower(Text),string.lower(V[1])) then
			TheResult = true
		end
	end
	return TheResult
end


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == EIClose or source == InfoExit then
		guiSetProperty(EIBG,"Visible","False")
		guiSetProperty(InfoBG,"Visible","False")
		showCursor(false)
	elseif source == EISearch then
		if guiCheckBoxGetSelected(SerialCheck) == true and guiCheckBoxGetSelected(NameCheck) == true or guiCheckBoxGetSelected(SerialCheck) == false and guiCheckBoxGetSelected(NameCheck) == false then
			exports["[4L]Notification"]:addNotification("Fazet Chie Dash ?!","error")
		else
			local finalText = tostring(guiGetText(SearchBox))
			if IsRealText(finalText) then
				if guiCheckBoxGetSelected(NameCheck) == true then
					triggerServerEvent("searchPlayerFromName",getLocalPlayer(),getLocalPlayer(),finalText)
				elseif guiCheckBoxGetSelected(SerialCheck) == true then
					triggerServerEvent("searchPlayerFromSerial",getLocalPlayer(),getLocalPlayer(),finalText)
				else
					exports["[4L]Notification"]:addNotification("Fazet Chie Dash ?!","error")
				end
			else
				exports["[4L]Notification"]:addNotification("Lotfan Yek Matne Dorost Vared Konid!","error")
			end
		end
	end
end)

local gunrv = nil
mtrMode = false

function gunRVFunction(wep, ammo, clip, px, py, pz, car)
	if gunrv then
		if car and getElementType(car) == "vehicle" then
			triggerServerEvent("gunrv:respawnVehicle", resourceRoot, car)
			outputChatBox("Khodro Respawn Shod!", 25,255,25)
		end
	end

	if mtrMode then
		triggerServerEvent("bedeMeter", getLocalPlayer(), getLocalPlayer(),px,py,pz)
	end
end
addEventHandler ("onClientPlayerWeaponFire", localPlayer, gunRVFunction)

addEvent("toggleGunrv", true)
addEventHandler("toggleGunrv", root,
function ()
    if gunrv == true then
        gunrv = false
		outputChatBox("#00ff00(GunRV): #ffffffGunRV #ff0000Gheyre Faal #ffffffShod",255,255,0,true)
    else
        gunrv = true
		outputChatBox("#00ff00(GunRV): #ffffffGunRV #00ff00Faal #ffffffShod",255,255,0,true)
    end
end
)



addEvent("toggleMeter", true)
addEventHandler("toggleMeter", root,
function ()
    if mtrMode == true then
        mtrMode = false
		outputChatBox("#ff0000Meter: Gheyre Faal",255,255,0,true)
    else
        mtrMode = true
		outputChatBox("#00ff00Meter: Faal",255,255,0,true)
    end
end
)


pSound = {}


addEvent("playSoundForVehicle",true)
addEventHandler("playSoundForVehicle",getLocalPlayer(),function(thePlayer,SoundID)
	if SoundID == 1 then
		pSound[thePlayer] = playSound("Sounds/Engine.mp3",false)
		setSoundVolume(pSound[thePlayer],1.00)
	elseif SoundID == 2 then
		pSound[thePlayer] = playSound("Sounds/Brake.mp3",false)
		setSoundVolume(pSound[thePlayer],1.00)
	elseif SoundID == 3 then
		pSound[thePlayer] = playSound("Sounds/Brake2.mp3",false)
		setSoundVolume(pSound[thePlayer],1.00)
	end
end)

addEvent("stopSoundForVehicle",true)
addEventHandler("stopSoundForVehicle",getLocalPlayer(),function(thePlayer)
	if pSound[thePlayer] then
		if isElement(pSound[thePlayer]) then
			stopSound(pSound[thePlayer])
			pSound[thePlayer] = nil
		end
	end
end)

vSound = {}
addEvent("startFilling",true)
addEventHandler("startFilling",getRootElement(),function(vehicle)
	if vSound[vehicle] then
		if isElement(vSound[vehicle]) then
			stopSound(vSound[vehicle])
		end
		vSound[vehicle] = nil
	end
	
	vSound[vehicle] = playSound3D("Fuel.mp3",0,0,0,true)
	attachElements(vSound[vehicle],vehicle)
	setSoundMaxDistance(vSound[vehicle],20)
	setSoundVolume(vSound[vehicle],0.8)
	
end)

addEvent("stopFilling",true)
addEventHandler("stopFilling",getRootElement(),function(vehicle)
	if vSound[vehicle] then
		if isElement(vSound[vehicle]) then
			stopSound(vSound[vehicle])
		end
		vSound[vehicle] = nil
	end
end)


mehranbg = guiCreateWindow(0.32, 0.38, 0.37, 0.18, "Mehran Box", true)
guiWindowSetMovable(mehranbg, false)
guiWindowSetSizable(mehranbg, false)
guiSetAlpha(mehranbg, 1.00)

mehranplay = guiCreateButton(0.56, 0.25, 0.14, 0.17, "PLAY", true, mehranbg)
guiSetFont(mehranplay, "default-bold-small")
guiSetProperty(mehranplay, "NormalTextColour", "FFF900DE")
mehranlink = guiCreateEdit(0.02, 0.25, 0.52, 0.17, "", true, mehranbg)
mehranstop = guiCreateButton(0.72, 0.25, 0.14, 0.17, "STOP", true, mehranbg)
guiSetFont(mehranstop, "default-bold-small")
guiSetProperty(mehranstop, "NormalTextColour", "FFF80005")
mehranclose = guiCreateButton(0.72, 0.45, 0.14, 0.17, "CLOSE", true, mehranbg)
guiSetFont(mehranclose, "default-bold-small")
guiSetProperty(mehranclose, "NormalTextColour", "FFF80005")

guiSetVisible(mehranbg,false)


addEvent("showMehranBox",true)
addEventHandler("showMehranBox",getLocalPlayer(),function(thePlayer)
	guiSetVisible(mehranbg,true)
	showCursor(true)
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == mehranplay then
		local linkesh = guiGetText(mehranlink)
		if #linkesh >= 1 then
			triggerServerEvent("playMehranBox",getLocalPlayer(),getLocalPlayer(),linkesh)
		else
			notfSys:addNotification("Link Qazie Shode ...","info")
		end
	elseif source == mehranstop then
		triggerServerEvent("stopMehranBox",getLocalPlayer(),getLocalPlayer())
	elseif source == mehranclose then
		guiSetVisible(mehranbg,false)
		showCursor(false)
	end
end)

MySound = {}

addEvent("playMehranBoxFinal",true)
addEventHandler("playMehranBoxFinal",getRootElement(),function(thePlayer,link2,x,y,z,carww)
	if MySound[thePlayer] then
		if isElement(MySound[thePlayer]) then
			stopSound(MySound[thePlayer])
		end
		MySound[thePlayer] = nil
	end
	MySound[thePlayer] = playSound3D(tostring(link2),x,y,z,false)
	setSoundMaxDistance(MySound[thePlayer],100)
	setSoundVolume(MySound[thePlayer],0.5)
	attachElements(MySound[thePlayer],carww)
end)

addEvent("stopMehranBoxFinal",true)
addEventHandler("stopMehranBoxFinal",getRootElement(),function(thePlayer)
	if MySound[thePlayer] then
		if isElement(MySound[thePlayer]) then
			stopSound(MySound[thePlayer])
		end
		MySound[thePlayer] = nil
	end
end)


local gunf = nil

function gunFFunction(wep, ammo, clip, px, py, pz, car)
	if gunf then
		if wep == 24 then
			if car and getElementType(car) == "vehicle" then
				triggerServerEvent("gunf:FinVeh", resourceRoot,car,localPlayer)
			end
		end
	end
end
addEventHandler ("onClientPlayerWeaponFire", localPlayer, gunFFunction)

addEvent("toggleGunF", true)
addEventHandler("toggleGunF", root,
function ()
    if gunf == true then
        gunf = false
		outputChatBox("#00ff00(GunF): #ffffffGunF #ff0000Gheyre Faal #ffffffShod",255,255,0,true)
    else
        gunf = true
		outputChatBox("#00ff00(GunF): #ffffffGunF #00ff00Faal #ffffffShod",255,255,0,true)
    end
end
)