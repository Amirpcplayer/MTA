local accSys = exports["[4L]Accounts"]

function findEmptyCarSeat(vehicle)
    local max = getVehicleMaxPassengers(vehicle)
    local pas = getVehicleOccupants(vehicle)
    for i=1, max do
        if not pas[i] then
            return i
        end
    end
    return false
end

addCommandHandler("cuffp",function(thePlayer,cmd,target)
	--if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 or accSys:GetPlayerData(thePlayer,"pFaction") >= 10 and accSys:GetPlayerData(thePlayer,"pFaction") <= 15 or accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
		if target then
			local taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				if getElementData(taraf,"inCuffp") == true then
					outputChatBox("#ff0000(Error): In Player Cuff Ast!",thePlayer,255,255,255,true)
				else
					if isPedInVehicle(taraf) == false then
						x,y,z = getElementPosition(thePlayer)
						px,py,pz = getElementPosition(taraf)
						dis = getDistanceBetweenPoints3D(px,py,pz,x,y,z)
						if dis <= 10 then
							toggleAllControls(taraf,false)
							attachElements(taraf,thePlayer,0,0.5,0)
							setElementFrozen(taraf,true)
							setElementData(taraf,"inCuffp",true)
							outputChatBox("#00ff00(Cuff): #ffffffShoma #cccccc"..getPlayerName(taraf).." #ffffffRa Cuff Kardid",thePlayer,255,255,255,true)
							outputChatBox("#00ff00(Cuff): #ffffffShoma Tavasot #cccccc"..getPlayerName(thePlayer).." #ffffffCuff Shodid",taraf,255,255,255,true)
						end
					else
						outputChatBox("#ff0000In Player Dar Mashin Ast!",thePlayer,255,255,255,true)
					end
				end
			end
		else
			outputChatBox("Bezan : /"..cmd.." <id/partofname>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Mafia Ya Department Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("uncuffp",function(thePlayer,cmd,target)
	--if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 or accSys:GetPlayerData(thePlayer,"pFaction") >= 10 and accSys:GetPlayerData(thePlayer,"pFaction") <= 15 or accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
		if target then
			local taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				if getElementData(taraf,"inCuffp") == true then
					x,y,z = getElementPosition(thePlayer)
					px,py,pz = getElementPosition(taraf)
					dis = getDistanceBetweenPoints3D(px,py,pz,x,y,z)
					if dis <= 10 then
						toggleAllControls(taraf,true)
						detachElements(taraf)
						setElementFrozen(taraf,false)
						setElementData(taraf,"inCuffp",false)
						outputChatBox("#00ff00(Cuff): #ffffffShoma #cccccc"..getPlayerName(taraf).." #ffffffRa UnCuff Kardid",thePlayer,255,255,255,true)
						outputChatBox("#00ff00(Cuff): #ffffffShoma Tavasot #cccccc"..getPlayerName(thePlayer).." #ffffffUnCuff Shodid",taraf,255,255,255,true)
					end
				else
					outputChatBox("#ff0000(Error): In Player Cuff Nist!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("Bezan : /"..cmd.." <id/partofname>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Department Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("getcuffp",function(thePlayer,cmd,target)
	--if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 or accSys:GetPlayerData(thePlayer,"pFaction") >= 10 and accSys:GetPlayerData(thePlayer,"pFaction") <= 15 or accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
	if accSys:GetPlayerData(thePlayer,"pFaction") >= 1 and accSys:GetPlayerData(thePlayer,"pFaction") <= 3 then
		if target then
			local taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				if getElementData(taraf,"inCuffp") == true then
					x,y,z = getElementPosition(thePlayer)
					px,py,pz = getElementPosition(taraf)
					dis = getDistanceBetweenPoints3D(px,py,pz,x,y,z)
					if dis <= 20 then
						Vehicle = getPedOccupiedVehicle(thePlayer)
						if isPedInVehicle(taraf) == true and isPedInVehicle(thePlayer) == false then
							removePedFromVehicle(taraf)
							toggleAllControls(taraf,false)
							attachElements(taraf,thePlayer,0,0.5,0)
							setElementFrozen(taraf,true)
							outputChatBox("#00ff00(Cuff): #ffffffShoma #cccccc"..getPlayerName(taraf).." #ffffffRa Remove GetCuff Kardid",thePlayer,255,255,255,true)
							outputChatBox("#00ff00(Cuff): #ffffffShoma Tavasot #cccccc"..getPlayerName(thePlayer).." #ffffffRemove GetCuff Shodid",taraf,255,255,255,true)
						elseif isPedInVehicle(thePlayer) == false and isPedInVehicle(taraf) == false then
							outputChatBox("#ff0000(Error): Shoma Dar Mashin Nistid!",thePlayer,255,255,255,true)
						elseif isPedInVehicle(thePlayer) == true and findEmptyCarSeat(Vehicle) and isPedInVehicle(taraf) == false then
							detachElements(taraf)
							warpPedIntoVehicle(taraf,Vehicle,findEmptyCarSeat(Vehicle))
							outputChatBox("#00ff00(Cuff): #ffffffShoma #cccccc"..getPlayerName(taraf).." #ffffffRa GetCuff Kardid",thePlayer,255,255,255,true)
							outputChatBox("#00ff00(Cuff): #ffffffShoma Tavasot #cccccc"..getPlayerName(thePlayer).." #ffffffGetCuff Shodid",taraf,255,255,255,true)
						else
							outputChatBox("#ff0000(Error): Mashin Jaye Khali Nadarad!",thePlayer,255,255,255,true)
						end
					end
				else
					outputChatBox("#ff0000(Error): In Player Cuff Nist!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("Bezan : /"..cmd.." <id/partofname>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Department Nistid!",thePlayer,255,255,255,true)
	end
end)