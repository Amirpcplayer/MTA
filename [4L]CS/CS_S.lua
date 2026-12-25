local accSys = exports["[4L]Accounts"]

local CSList = {}
local MarkerList = {}

CSLoc = {
	{678.205078125,789.2734375,-31.232475280762},
	{707.6572265625,816.9775390625,-31.226665496826},
	{669.4150390625,844.287109375,-43.9609375},
	{622.9814453125,842.37890625,-43.9609375},
	{633.0576171875,891.8154296875,-42.9609375},
}

Shans = math.random(1,5)
MarkerList[1] = createMarker(CSLoc[Shans][1],CSLoc[Shans][2],CSLoc[Shans][3],"checkpoint",1.1,255,0,0,25)
setElementDimension(MarkerList[1],5)

addEventHandler("onMarkerHit",getRootElement(),function(hitElement)
	if source == MarkerList[1] then
		if CSList[hitElement] ~= nil and CSList[hitElement] >= 1 then
			destroyElement(MarkerList[1])
			CSList[hitElement] = CSList[hitElement] - 1
			Shans = math.random(1,5)
			MarkerList[1] = createMarker(CSLoc[Shans][1],CSLoc[Shans][2],CSLoc[Shans][3],"checkpoint",1.1,255,0,0,25)
			setElementDimension(MarkerList[1],5)
		elseif CSList[hitElement] ~= nil and CSList[hitElement] == 0 then
			setElementDimension(hitElement,0)
			setElementInterior(hitElement,0)
			CSList[hitElement] = 0
			if tonumber(accSys:GetPlayerData(hitElement,"pFaction")) >= 1 then
				setElementModel(hitElement,accSys:GetPlayerData(hitElement,"pFactionSkin"))
			else
				setElementModel(hitElement,accSys:GetPlayerData(hitElement,"pSkin"))
			end
			setElementData(hitElement,"inCS",false)
			toggleControl(hitElement,"jump", true)
			toggleControl(hitElement,"sprint", true)
			toggleControl(hitElement,"look_behind", true)
			toggleControl(hitElement,"change_camera", true)
			toggleControl(hitElement,"crouch", true)
			toggleControl(hitElement,"fire", true)
			toggleControl(hitElement,"aim_weapon", true)
			toggleControl(hitElement,"next_weapon", true)
			toggleControl(hitElement,"previous_weapon", true)
			toggleControl(hitElement,"left", true)
			toggleControl(hitElement,"right", true)
			toggleControl(hitElement,"backwards", true)
			toggleControl(hitElement,"enter_exit", true)
			setPedWalkingStyle(hitElement,0)
			outputChatBox("#ff0000(CS-Warn): #ffffffCommunity Service Shoma Be #ff0000Etmam #ffffffResid",hitElement,255,255,255,true)
		end
	end
end)

addCommandHandler("cs",function(thePlayer,cmd,target,Tedad,Reason)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target and tonumber(Tedad) and Reason then
			local taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				CSList[taraf] = math.floor(tonumber(Tedad))
				outputChatBox("#ff0000(CS-Warn): Player "..getPlayerName(taraf).." Tavasot Admin "..getPlayerName(thePlayer).." Be Tedad "..tonumber(Tedad).." Community Service Tab'id Shod, Dalil : "..Reason.."",root,255,255,255,true)
				if isPedInVehicle(taraf) then
					removePedFromVehicle(taraf)
				end
				setElementPosition(taraf,math.random(653,660),788,-30.2)
				setElementDimension(taraf,5)
				setElementInterior(taraf,0)
				setElementModel(taraf,210)
				setPedWalkingStyle(taraf,55)
				setElementData(taraf,"inCS",true)
				toggleControl(taraf,"jump", false)
				toggleControl(taraf,"sprint", false)
				toggleControl(taraf,"look_behind", false)
				toggleControl(taraf,"change_camera", false)
				toggleControl(taraf,"crouch", false)
				toggleControl(taraf,"fire", false)
				toggleControl(taraf,"aim_weapon", false)
				toggleControl(taraf,"next_weapon", false)
				toggleControl(taraf,"previous_weapon", false)
				toggleControl(taraf,"left", false)
				toggleControl(taraf,"right", false)
				toggleControl(taraf,"backwards", false)
				toggleControl(taraf,"enter_exit", false)
			end
		else
			outputChatBox("Bezan: /"..cmd.." <Partofname/ID> <Tedad> <Reason>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("uncs",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target then
			local taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				CSList[taraf] = 0
				outputChatBox("#ff0000(CS-Warn): #ffffffShoma Player "..getPlayerName(taraf).." Ra UnCS Kardid",thePlayer,255,255,255,true)
				outputChatBox("#ff0000(CS-Warn): #ffffffAdmin "..getPlayerName(thePlayer).." Shoma Ra UnCS Kard",taraf,255,255,255,true)
				setElementDimension(taraf,0)
				setElementInterior(taraf,0)
				CSList[taraf] = 0
				if tonumber(accSys:GetPlayerData(taraf,"pFaction")) >= 1 then
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pFactionSkin"))
				else
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
				end
				setElementData(taraf,"inCS",false)
				toggleControl(taraf,"jump", true)
				toggleControl(taraf,"sprint", true)
				toggleControl(taraf,"look_behind", true)
				toggleControl(taraf,"change_camera", true)
				toggleControl(taraf,"crouch", true)
				toggleControl(taraf,"fire", true)
				toggleControl(taraf,"aim_weapon", true)
				toggleControl(taraf,"next_weapon", true)
				toggleControl(taraf,"previous_weapon", true)
				toggleControl(taraf,"left", true)
				toggleControl(taraf,"right", true)
				toggleControl(taraf,"backwards", true)
				toggleControl(taraf,"enter_exit", true)
				setPedWalkingStyle(taraf,0)
			end
		else
			outputChatBox("Bezan: /"..cmd.." <Partofname/ID>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end)

addEventHandler("onPlayerSpawn",getRootElement(),function()
	if getElementData(source,"loggedIn") then
		if tonumber(accSys:GetPlayerData(source,"pCS")) >= 1 then
			CSList[source] = tonumber(accSys:GetPlayerData(source,"pCS"))
			print("CS "..getPlayerName(source).." Gived")
			setElementData(source,"inCS",false)
			toggleControl(source,"jump", false)
			toggleControl(source,"sprint", false)
			toggleControl(source,"look_behind", false)
			toggleControl(source,"change_camera", false)
			toggleControl(source,"crouch", false)
			toggleControl(source,"fire", false)
			toggleControl(source,"aim_weapon", false)
			toggleControl(source,"next_weapon", false)
			toggleControl(source,"previous_weapon", false)
			toggleControl(source,"left", false)
			toggleControl(source,"right", false)
			toggleControl(source,"backwards", false)
			toggleControl(source,"enter_exit", false)
			setPedWalkingStyle(source,55)
		end
	end
end)
addEventHandler("onPlayerQuit",getRootElement(),function()
	if CSList[source] ~= nil and CSList[source] >= 0 then
		accSys:SetPlayerData(source,"pCS",CSList[source])
		print("CS "..getPlayerName(source).." Saved")
	end
end)