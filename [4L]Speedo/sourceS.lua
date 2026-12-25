
local miscSys = exports["[4L]Core"]
isBike2 = {[509]=true, [481]=true, [462]=true, [581]=true, [473]=true, [593]=true, [519]=true, [468]=true, [522]=true, [521]=true, [577]=true, [510]=true, [472]=true, [493]=true, [484]=true, [430]=true, [453]=true, [452]=true, [446]=true, [454]=true, [592]=true, [577]=true, [511]=true, [512]=true, [593]=true, [520]=true, [553]=true, [476]=true, [519]=true, [460]=true, [513]=true, [548]=true, [425]=true, [417]=true, [487]=true, [488]=true, [497]=true, [563]=true, [447]=true, [469]=true, [463]=true, [461]=true, [448]=true, [595]=true, [586]=true}
--isBike2 = {[509]=true, [481]=true, [462]=true, [581]=true, [473]=true, [593]=true, [519]=true, [577]=true, [510]=true}
addEvent("cheraq", true)
addEventHandler("cheraq", root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		if isBike[getElementModel(vehicle)] then return end
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			if getVehicleOverrideLights(vehicle) ~= 2 then
				setVehicleOverrideLights(vehicle, 2)
			else
				setVehicleOverrideLights(vehicle, 1)
			end
		end
	end
end
)



isBike = {[509]=true, [481]=true, [510]=true}
addEvent("beband", true)
addEventHandler("beband",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		if isBike2[getElementModel(vehicle)] then return end
			setElementData(source, "kamarband", false)
			triggerClientEvent ( source, "PlayKamarbandClose", source)
	end
end
)

addEvent("bazkon", true)
addEventHandler("bazkon",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		if isBike2[getElementModel(vehicle)] then return end
			setElementData(source, "kamarband", true)
			triggerClientEvent ( source, "PlayKamarbandOpen", source)
	end
end
)

function exitVehicle ( thePlayer, seat, jacked )
	setElementData(thePlayer, "kamarband", false)
end
addEventHandler ( "onVehicleStartExit", getRootElement(), exitVehicle)

function defaultBelt()
	if getElementData(source, "kamarband") == true then
		setElementData(source, "kamarband", false)
	end
end
addEventHandler ( "onPlayerQuit", root, defaultBelt )

function exitMashin ( thePlayer, seat, jacked )
	local vehicle = getPedOccupiedVehicle(thePlayer)
	if vehicle then
		if isBike[getElementModel(vehicle)] then return end
		local seat = getPedOccupiedVehicleSeat (thePlayer)
		if tonumber(seat) == 0 then
			local engine = getVehicleEngineState(vehicle)
			if engine == true then
				setElementData(vehicle, "motor", true)
			else
				setElementData(vehicle, "motor", false)
			end
		end
	end
end
addEventHandler ( "onVehicleStartExit", getRootElement(), exitMashin)

function enterMashin ( thePlayer, seat, jacked )
	local vehicle = getPedOccupiedVehicle(thePlayer)
	if vehicle then
		if isBike[getElementModel(vehicle)] then return end
		local seat = getPedOccupiedVehicleSeat (thePlayer)
		if tonumber(seat) == 0 then
			if getElementData(vehicle, "motor") == true then
				setVehicleEngineState(vehicle, true)
			else
				setVehicleEngineState(vehicle, false)
			end
			if tonumber(getElementData(vehicle,"nitro")) == 1 then
			addVehicleUpgrade ( vehicle, 1008 )
			elseif tonumber(getElementData(vehicle,"nitro")) == 2 then
			addVehicleUpgrade ( vehicle, 1009 )
			elseif tonumber(getElementData(vehicle,"nitro")) == 3 then
			addVehicleUpgrade ( vehicle, 1010 )
			end
			if isBike2[getElementModel(vehicle)] then return end
			if getElementData(vehicle, "motor") == false then
				toggleControl ( thePlayer, "handbrake",false )
				setControlState(thePlayer, "handbrake", true)
				setElementData(vehicle, "dasti", true)
			end
		end
	end
end
addEventHandler ( "onVehicleEnter", getRootElement(), enterMashin)





addEvent("Dasti", true)
addEventHandler("Dasti",root,
function()
	local vehicle = getPedOccupiedVehicle(source)
	if vehicle then
		if isBike2[getElementModel(vehicle)] then return end
		local seat = getPedOccupiedVehicleSeat (source)
		if tonumber(seat) == 0 then
			if getElementData(vehicle, "dasti") and getElementData(vehicle, "dasti") == true then
				toggleControl(source, "handbrake", true)
				setControlState(source, "handbrake", false)
				setElementData(vehicle, "dasti", false)
				triggerClientEvent ( source, "PlayFalse", source)
			else
				toggleControl ( source, "handbrake",false )
				setControlState(source, "handbrake", true)
				setElementData(vehicle, "dasti", true)
				triggerClientEvent ( source, "PlayTrue", source)
			end
		end
	end
end
)


-- fixe Kill Shodan Hengame Benzin Zadan




