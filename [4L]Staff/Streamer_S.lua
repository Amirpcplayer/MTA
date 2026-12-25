local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
local coreSys = exports["[4L]Core"]
local notfSys = exports["[4L]Notification"]
dbpTime = 500

function Sendstreamer(Str)
for index,allstreamer in ipairs(getElementsByType("player")) do
if getElementData(allstreamer,"loggedIn") == true then
local str = tonumber(accSys:GetPlayerData(allMafia, "pStreamer"))
if str >= 1 and str <= 7 then
outputChatBox(tostring(Str),allMafia,255,255,255,true)
end
end
end
end


local streamerRanks = {
	[1] = {"Trial Streamer"},
	[2] = {"Streamer"},
	[3] = {"Pro Streamer"},
	[4] = {"Legend Streamer"},
	[5] = {"Streamer Manager"},
	[6] = {"Video Maker"},
	[7] = {"Video Editor"},
}

KolAccounts = 0

function CanUseCommands(thePlayer,taraf)
	local yourStreamer = tonumber(accSys:GetPlayerData(taraf,"pStreamer"))
	local myStreamer = tonumber(accSys:GetPlayerData(thePlayer,"pStreamer"))
	if myStreamer >= yourStreamer then
		return true
	else
		return false
	end
end




cmd = {
 ["streamers"] = true,["makestreamer"] = true,
}



function GetAllStreamers()
	strTable = {}
	for i,v in ipairs(getElementsByType("player")) do
		if getElementData(v,"loggedIn") == true then
			if tonumber(accSys:GetPlayerData(v,"pStreamer")) >= 1 and tonumber(accSys:GetPlayerData(v,"pStreamer")) <= 7 then
				table.insert(strTable,{player = accSys:GetPlayerData(v,"pName"), streamerlevel = tonumber(accSys:GetPlayerData(v,"pStreamer"))})
			end
		end
	end
	table.sort(strTable, function (a, b) return a.streamerlevel > b.streamerlevel end);
	return strTable
end


addCommandHandler("streamers",function(thePlayer,cmd)
	local tedad = GetAllStreamers()
	sendPlayerMessage("#00ff00#ffffff Online Streamers: #00ff00"..#tedad.."",thePlayer,255,255,255,true)
	for i,v in ipairs(strTable) do
		if i >= 1 then
		if getElementData(getPlayerFromName(v.player),"StreamerDuty") then
				sendPlayerMessage("#00ff00[#00ff00"..i.."#00ff00] - #00ff00Name: #FFFFFF"..(v.player).."#00ff00 Rank: #FFFFFF"..streamerRanks[v.streamerlevel][1].." #00ff00[#00ff00On-Duty#00ff00]",thePlayer,255,255,255,true)
			else
				sendPlayerMessage("#00ff00[#00ff00"..i.."#00ff00] - #00ff00Name: #FFFFFF"..(v.player).."#00ff00 Rank: #FFFFFF"..streamerRanks[v.streamerlevel][1].." #00ff00[#FF0000Off-Duty#00ff00]",thePlayer,255,255,255,true)
			end
		end
	end
end,false,false)


addCommandHandler("sduty",function(thePlayer,cmd)
	if accSys:GetPlayerData(thePlayer,"pStreamer") >= 1 then
		local rank = tonumber(accSys:GetPlayerData(thePlayer,"pStreamer"))
		if getElementData(thePlayer,"StreamerDuty") then
			setElementData(thePlayer,"StreamerDuty",nil)
			setElementData(thePlayer,"invincible",nil)
			sendPlayerMessage("#ffffff** Streamer Duty #ff0000Qeyre Fa'al#ffffff Shod!",thePlayer,255,255,255,true)
			sendAdminWarn(""..streamerRanks[rank][1].." #ffa700"..getPlayerName(thePlayer).."#FFFFFF Halate #ffa700Steamer Duty#ffffff ra #FF0000Qeyre Fa'al#FFFFFF Kard!",1)
			
			if tonumber(accSys:GetPlayerData(thePlayer,"pFaction")) >= 1 then
				setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pFactionSkin")))
			else
				setElementModel(thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pSkin")))
			end
		else
			setElementData(thePlayer,"StreamerDuty",true)
			setElementData(thePlayer,"invincible",true)
			sendPlayerMessage("#ffffff** Streamer Duty #00ff00Fa'al#ffffff Shod!",thePlayer,255,255,255,true)
			sendAdminWarn(""..streamerRanks[rank][1].." #ffa700"..getPlayerName(thePlayer).."#FFFFFF Halate #ffa700Streamer Duty#ffffff ra #00FF00Fa'al#FFFFFF Kard!",1)
		end
	end
end,false,false)


addCommandHandler("makestreamer",function(thePlayer,cmd,target,Rank)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
		if target and tonumber(Rank) then
			local StreamerRank = tonumber(Rank)
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if StreamerRank >= 1 and StreamerRank <= #streamerRanks then
					local RankName = streamerRanks[StreamerRank][1]
					sendPlayerMessage("#00ff00[Streamer]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Be #00ff00"..RankName.."#ffffff Promote Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Streamer]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Be #00ff00"..RankName.."#ffffff Promote Shodid!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pStreamer",StreamerRank)
				elseif StreamerRank == 0 then
					sendPlayerMessage("#00ff00[Streamer]:#ffffff Shoma #00ff00"..getPlayerName(taraf).."#ffffff Ra Az Team Staff #ff0000Demote#ffffff Kardid!",thePlayer,255,255,255,true)
					sendPlayerMessage("#00ff00[Streamer]:#ffffff Shoma Tavasote #00ff00"..getPlayerName(thePlayer).."#ffffff Az Team Staff #ff0000Demote#ffffff Shodid!",taraf,255,255,255,true)
					accSys:SetPlayerData(taraf,"pStreamer",0)
				else
					sendPlayerMessage("#ff0000[Error]:#ffffffID Haye mojaz: Az 1 Ta "..#streamerRanks.."",thePlayer,255,255,255,true)
				end
			end
		else
			sendPlayerMessage("Synatx: /"..cmd.." <Partofname/ID> <Rank-ID>",thePlayer,205,205,205,true)
		end
	else
		sendPlayerMessage("#ff0000[Error] Shoma Dastresi Be in CMD nadarid!",thePlayer,255,255,255,true)
	end
end,false,false)
