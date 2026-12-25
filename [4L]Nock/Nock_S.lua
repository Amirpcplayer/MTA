local accSys = exports["[4L]Accounts"]
local coreSys = exports["[4L]Core"]

function SendMedic(Str)
	for index,allMafia in ipairs(getElementsByType("player")) do
		if getElementData(allMafia,"loggedIn") == true then
			local fac = tonumber(accSys:GetPlayerData(allMafia, "pFaction"))
			if fac == 4 then
				outputChatBox(tostring(Str),allMafia,255,255,255,true)
			end
		end
	end
end

local Faction = {
{"Edare Police","#507dde",80,125,222, 281},-- 1
{"Criminal Investigation Department","#2f64e1",47,100,225, 265},-- 2
{"Security Unit","#1953e6",25,83,230, 282},-- 3
{"Pezeshk","#ff7700",255,119,0, 70},-- 4
{"Hitman Agency","#7a0707",122,7,7, 117},-- 5
{"Edare Amoozesh","#2fa1d6",47,161,214, 172},-- 6
{"KhabarNegar","#cd5c5c",205,92,92, 295},-- 7
{"Shahrdar","#ef179d",191, 24, 189, 153},-- 8
{"Mechanic","#649c9e",100,156,158, 50},-- 9

{"Tokyo Gang","#cf9c0a",255, 255, 255, 108},-- 10
{"Piky Gang","#00FFF7",255, 255, 255, 178},-- 11
{"Virus Gang","#FF2D00",255,255,255, 255},-- 12
{"Gang - oFF","#9400FF",255, 255, 255, 223},-- 13
{"CraCkPoTs Gang","#9400FF",255, 255, 255, 223},-- 14
{"Grove Street","#008000",255, 255, 255, 270},-- 15

{"Hackers","#686e9b",104,110,155, 210},-- 16
}

addEventHandler("onPlayerQuit",getRootElement(),function()
	if getElementData(source,"inDie") == true then
		accSys:SetPlayerData(source,"pNock",1)
	elseif getElementData(source,"inDie") == false then
		accSys:SetPlayerData(source,"pNock",0)
	end
end)

addEventHandler("onPlayerLoggedIn",getRootElement(),function()
	if source then
		if tonumber(accSys:GetPlayerData(source,"pNock")) >= 1 then
			if getElementData(source,"inCarFight") or getElementData(source,"inPaintBall") or getElementData(source,"inCapture") >= 1 then
			else
				sources = source
				setTimer(function()
				triggerClientEvent("Mord",sources,sources,sources)
				local x,y,z =  2002.6,-1445,13.5
				local rx,ry,rz = 0,0,135
				fadeCamera(sources,false,0.1)
				spawnPlayer(sources,x,y,z)
				setElementDimension(sources,0)
				setElementInterior(sources,0)
				setCameraTarget(sources,sources)
				toggleAllControls(sources,false)
				toggleControl(sources,"chatbox",true)
				if tonumber(accSys:GetPlayerData(sources,"pFaction")) >= 1 then
					setElementModel(sources,accSys:GetPlayerData(sources,"pFactionSkin"))
				else
					setElementModel(sources,accSys:GetPlayerData(sources,"pSkin"))
				end
				setTimer(function()
					setPlayerNametagColor(sources,150,0,0)
					setPlayerNametagText(sources,""..getPlayerName(sources).."("..getElementData(sources,"ID")..")(Nock)")
					setPedArmor(sources,100)
					setElementHealth(sources,100)
					setElementAlpha(sources,255)
					setElementFrozen(sources,true)
					setElementData(sources,"inDie",true)
					setPedAnimation(sources,"CRACK","crckdeth"..math.random(1,4).."",1000,false,false)
					--setCameraMatrix(sources,x,y,z+10,x,y,z,rz,rz,rz)
					setCameraTarget(sources,sources)
					fadeCamera(sources,true,0.2)
					if isPedHeadless(sources) then
						setPedHeadless(sources, false)
					end
				end,100,1)
				end,100,1)
				SendMedic("#ff0000(Medic-Log): #ffffffPlayer #c0c0c0"..getPlayerName(source).." #ffffffMord, (Player Bamerda)")
			end
		end
	end
end)

addEventHandler("onPlayerWasted",getRootElement(),function()
	if source then
		if tonumber(accSys:GetPlayerData(source,"pJail")) >= 1 then
		else
			if getElementData(source,"inCarFight") or getElementData(source,"inPaintBall") or getElementData(source,"inCapture") >= 1 or getElementData(source,"joinCapture") == true  then
			else
				triggerClientEvent("Mord",source,source,source)
				local x,y,z = getElementPosition(source)
				local rx,ry,rz = getElementRotation(source)
				sources = source
				fadeCamera(source,false,0.1)
				spawnPlayer(source,x,y,z)
				toggleAllControls(source,false)
				toggleControl(source,"chatbox",true)
				if tonumber(accSys:GetPlayerData(source,"pFaction")) >= 1 then
					setElementModel(source,accSys:GetPlayerData(source,"pFactionSkin"))
				else
					setElementModel(source,accSys:GetPlayerData(source,"pSkin"))
				end
				setTimer(function()
					setPlayerNametagColor(sources,150,0,0)
					setPlayerNametagText(sources,""..getPlayerName(sources).."("..getElementData(sources,"ID")..")(Nock)")
					setPedArmor(sources,100)
					setElementHealth(sources,100)
					setElementAlpha(sources,255)
					setElementFrozen(sources,true)
					setElementData(sources,"inDie",true)
					setPedAnimation(sources,"CRACK","crckdeth"..math.random(1,4).."",1000,false,false)
					--setCameraMatrix(sources,x,y,z+10,x,y,z,rz,rz,rz)
					setCameraTarget(sources,sources)
					fadeCamera(sources,true,0.2)
					if isPedHeadless(sources) then
						setPedHeadless(sources, false)
					end
				end,100,1)
				SendMedic("#ff0000(Medic-Log): #ffffffPlayer #c0c0c0"..getPlayerName(source).." #ffffffMord, (Player Bamerda)")
			end
		end
	end
end)

addEvent("TimeMargTamom",true)
addEventHandler("TimeMargTamom",getRootElement(),function()
	if getElementData(source,"inDie") == true then
		setElementFrozen(source,false)
		coreSys:SpawnThatPlayer(source)
		toggleAllControls(source,true)
		setElementData(source,"inDie",false)
		setPedArmor(source,0)
		if tonumber(accSys:GetPlayerData(source,"pFaction")) == 0 then
			setPlayerNametagColor(source,255,255,255)
		else
			setPlayerNametagColor(source,Faction[tonumber(accSys:GetPlayerData(source,"pFaction"))][3],Faction[tonumber(accSys:GetPlayerData(source,"pFaction"))][4],Faction[tonumber(accSys:GetPlayerData(source,"pFaction"))][5])
		end
	end
end)

local MedicDarkhast = {}
local MarkerDarkhast = {}
local BlipDarkhast = {}

addCommandHandler("medic",function(thePlayer,cmd)
	if getElementData(thePlayer,"inDie") == true then
		outputChatBox("#ff0000(Medic): #ffffffDarkhast Shoma Baraye Medic Ersal Shod",thePlayer,255,255,255,true)
		SendMedic("#ff0000(Medic-Log): #ffffffPlayer #c0c0c0"..getPlayerName(thePlayer).." #ffffffDarkhast Ersal Kard")
		MedicDarkhast[getPlayerName(thePlayer)] = getPlayerName(thePlayer)
	else
		outputChatBox("#ff0000(Error): Shoma Zende Hastid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("adarkhast",function(thePlayer,cmd,Name)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 4 then
		if Name then
			if getElementData(getPlayerFromName(Name),"loggedIn") == true then
				MedicDarkhast[Name] = MedicDarkhast[Name][getPlayerName(thePlayer)]
				outputChatBox("#ff0000(Medic): #ffffffShoma Darkhast #c1c1c1"..Name.." #ffffffRa #00ff00Ghabool #ffffffKardid",thePlayer,255,255,255,true)
				outputChatBox("#ff0000(Medic): #c1c1c1"..getPlayerName(thePlayer).." #ffffffDarkhast Shoma Ra #00ff00Ghabool #ffffffKardid",getPlayerFromName(Name),255,255,255,true)
				x,y,z = getElementPosition(getPlayerFromName(Name))
				MarkerDarkhast[Name] = createMarker(x,y,z-2,"checkpoint",2,255,255,0,0,thePlayer)
				BlipDarkhast[Name] = createBlipAttachedTo(MarkerDarkhast[Name],0,2,255,0,0,255,0,99999.0,thePlayer)
				setElementData(BlipDarkhast[Name],"exclusiveBlip",true)
				pl = thePlayer
				setTimer(function() 
					destroyElement(MarkerDarkhast[Name])
					destroyElement(BlipDarkhast[Name])
					outputChatBox("#ff0000(Medic): #ffffffMarker Pak Shod",pl,255,255,255,true)
				end,60000,1)
			else
				outputChatBox("#ff0000(Error): In Player Dar Server Hozoor Nadarad!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("Bezan: /"..cmd.." <Name>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Medic Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("revive",function(thePlayer,cmd,Name)
	if accSys:GetPlayerData(thePlayer,"pFaction") == 4 then
		if Name then
			if getElementData(getPlayerFromName(Name),"loggedIn") == true then
				local x,y,z = getElementPosition(thePlayer)
				local xp,yp,zp = getElementPosition(getPlayerFromName(Name))
				dis = getDistanceBetweenPoints3D(xp,yp,zp,x,y,z)
				if dis <= 2 then
					if isPedInVehicle(thePlayer) then
						outputChatBox("#ff0000(Error): Dar Mashin Nemitavanid Revive Konid!",thePlayer,255,255,255,true)
					else
						if getElementData(thePlayer,"inDie") == true then
							outputChatBox("#ff0000(Error): Shoma Mordid Va Nemitavanid Revive Konid!",thePlayer,255,255,255,true)
						else
							setPedAnimation(thePlayer,"MEDIC","cpr",-1,false,false)
							setTimer(function()
								setPedAnimation(thePlayer,false)
								setElementFrozen(getPlayerFromName(Name),false)
								setElementData(getPlayerFromName(Name),"PedGM",false)
								toggleAllControls(getPlayerFromName(Name),true)
								spawnPlayer(getPlayerFromName(Name),xp,yp,zp)
								setCameraTarget(getPlayerFromName(Name),getPlayerFromName(Name))
								setPlayerNametagText(getPlayerFromName(Name),""..getPlayerName(getPlayerFromName(Name)).."("..getElementData(getPlayerFromName(Name),"ID")..")")
								if tonumber(accSys:GetPlayerData(getPlayerFromName(Name),"pFaction")) == 0 then
									setPlayerNametagColor(getPlayerFromName(Name),255,255,255)
								else
									setPlayerNametagColor(getPlayerFromName(Name),Faction[tonumber(accSys:GetPlayerData(getPlayerFromName(Name),"pFaction"))][3],Faction[tonumber(accSys:GetPlayerData(getPlayerFromName(Name),"pFaction"))][4],Faction[tonumber(accSys:GetPlayerData(getPlayerFromName(Name),"pFaction"))][5])
								end
								setElementModel(getPlayerFromName(Name),accSys:GetPlayerData(getPlayerFromName(Name),"pSkin"))
								if tonumber(accSys:GetPlayerData(getPlayerFromName(Name),"pFaction")) >= 1 then
									setElementModel(getPlayerFromName(Name),accSys:GetPlayerData(getPlayerFromName(Name),"pFactionSkin"))
								else
									setElementModel(getPlayerFromName(Name),accSys:GetPlayerData(getPlayerFromName(Name),"pSkin"))
								end
								triggerClientEvent("ReviveShodCancelKon",getPlayerFromName(Name),getPlayerFromName(Name),getPlayerFromName(Name))
								setElementData(getPlayerFromName(Name),"inDie",false)
								outputChatBox("#ff0000(Medic): #ffffffShoma #c1c1c1"..Name.." #ffffffRa #00ff00Revive #ffffffKardid",thePlayer,255,255,255,true)
								SendMedic("#ff0000(Medic-Log): #c1c1c1"..getPlayerName(thePlayer).." #ffffffPlayer #c1c1c1"..Name.." #ffffffRa #00ff00Revive #ffffffKard")
							end,8000,1)
						end
					end
				else
					outputChatBox("#ff0000(Error): Fasele Shoma Ba In Player Ziad Ast!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#ff0000(Error): In Player Dar Server Hozoor Nadarad!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("Bezan: /"..cmd.." <Name>",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Medic Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("arevive",function(thePlayer,cmd,target)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 1 then
		if target then
			taraf = exports["[4L]Core"]:findPlayer(thePlayer,target)
			if taraf then
				if getElementData(taraf,"inDie") == true then
					local xp,yp,zp = getElementPosition(taraf)
					setElementFrozen(taraf,false)
					setElementData(taraf,"PedGM",false)
					toggleAllControls(taraf,true)
					spawnPlayer(taraf,xp,yp,zp)
					setCameraTarget(taraf,taraf)
					setPlayerNametagText(taraf,""..getPlayerName(taraf).."("..getElementData(taraf,"ID")..")")
					if tonumber(accSys:GetPlayerData(taraf,"pFaction")) == 0 then
						setPlayerNametagColor(taraf,255,255,255)
					else
						setPlayerNametagColor(taraf,Faction[tonumber(accSys:GetPlayerData(taraf,"pFaction"))][3],Faction[tonumber(accSys:GetPlayerData(taraf,"pFaction"))][4],Faction[tonumber(accSys:GetPlayerData(taraf,"pFaction"))][5])
					end
					setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
					if tonumber(accSys:GetPlayerData(taraf,"pFaction")) >= 1 then
						setElementModel(taraf,accSys:GetPlayerData(taraf,"pFactionSkin"))
					else
						setElementModel(taraf,accSys:GetPlayerData(taraf,"pSkin"))
					end
					triggerClientEvent("ReviveShodCancelKon",taraf,taraf,taraf)
					setElementData(taraf,"inDie",false)
					outputChatBox("#ff0000(Medic): #ffffffShoma #c1c1c1"..getPlayerName(taraf).." #ffffffRa #00ff00Revive #ffffffKardid",thePlayer,255,255,255,true)
				else
					outputChatBox("#ff0000(Error): In Player Zende Ast",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("Bezan: /"..cmd.." <ID/PartOfName>",thePlayer,255,255,255,true)
		end
	end
end)