local accSys = exports["[4L]Accounts"]
addEvent("tuning->Neon", true)
addEventHandler("tuning->Neon", root, function(vehicle, neon)
	if vehicle then
		triggerClientEvent(root, "tuning->Neon", root, vehicle, neon)
	end
end)

local infoColors = "Color Ha: white, blue, green, red, yellow, pink, orange, lightblue, rasta, ice Or False"
addCommandHandler("setneon",
function (thePlayer, cmd, color)
	local theVehicle = getPedOccupiedVehicle ( thePlayer )
	if theVehicle then
		if accSys:GetPlayerData(thePlayer,"pFaction") == 9 then
			local color = tostring(color)
			if color == "white" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "blue" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "green" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "red" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "yellow" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "pink" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "orange" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "lightblue" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "rasta" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "ice" then
				setElementData(theVehicle, "tuning.neon", color)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Be Range "..color.." Set Shod", thePlayer, 255, 255, 255, true)
			elseif color == "false" then
				setElementData(theVehicle, "tuning.neon", false)
				setElementData(theVehicle, "vehicle.neon.active", false)
				outputChatBox("#00ff00(Neon): #ffffffNeon Bardashte Shod!", thePlayer, 255, 255, 255, true)
			else
				outputChatBox("#ff0000(Error): #ffffff"..infoColors, thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#ff0000(Error): #ffffffShoma Mechanic Nistid!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): #ffffffBaraye Inkar Bayad Dakhel Mashin Bashid!", thePlayer, 255, 255, 255, true)
	end
end)