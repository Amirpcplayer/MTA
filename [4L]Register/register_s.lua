local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]
local notfSys = exports["[4L]Notification"]
dbpTime = 500
GoldBonus = 50

tempReferral = {}
submitInfo = {}

function IsRealReferral(ReferralID)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pID"]) == tonumber(ReferralID) then
				dbFree(query)
				return row["pName"]
			end
		end
	end
	dbFree(query)
	return false
end

function OpenRegisterMenu(thePlayer)
	triggerClientEvent("showInformationPage",thePlayer,thePlayer)
end


addEvent("submitInformation",true)
addEventHandler("submitInformation",getRootElement(),function(thePlayer,RealName,Referral,Age,Sex)
	if not submitInfo[thePlayer] then	
		submitInfo[thePlayer] = true
		local pRealName = tostring(RealName)
		local pAge = tonumber(Age)
		local pGender = tonumber(Sex)
		
		accSys:SetPlayerData(thePlayer,"pRealName",pRealName)
		accSys:SetPlayerData(thePlayer,"pAge",pAge)
		accSys:SetPlayerData(thePlayer,"pGender",pGender)
		accSys:SetPlayerData(thePlayer,"pInfo",1)
		
		if tonumber(pGender) == 1 then
			accSys:SetPlayerData(thePlayer,"pSkin",83)
			setElementModel(thePlayer,83)
		elseif tonumber(pGender) == 2 then
			accSys:SetPlayerData(thePlayer,"pSkin",13)
			setElementModel(thePlayer,13)
		else
			accSys:SetPlayerData(thePlayer,"pSkin",83)
			setElementModel(thePlayer,83)
		end
		
		if tonumber(Referral) and tonumber(Referral) >= 0 then
			tempReferral[thePlayer] = tonumber(Referral)
		else
			tempReferral[thePlayer] = tonumber(0)
		end
		
		
		adminSys:OutPutChat("#00ff00[Information]:#FFFFFF Etela'at Shoma Dar System Sabt Shod!",thePlayer)
		if IsRealReferral(tempReferral[thePlayer]) then
			if tonumber(tempReferral[thePlayer]) ~= tonumber(accSys:GetPlayerData(thePlayer,"pID")) then
				accSys:SetPlayerData(thePlayer,"pReferral",tonumber(tempReferral[thePlayer]))
				adminSys:OutPutChat("#00ff00[Referral]:#FFFFFF Player #00ff00"..IsRealReferral(tempReferral[thePlayer]).."#FFFFFF Be Onvane Moarefe Shoma Entekhab Shod!",thePlayer)
				
				if getPlayerFromName(IsRealReferral(tempReferral[thePlayer])) then
					local Taraf = getPlayerFromName(IsRealReferral(tempReferral[thePlayer]))
					local Gold = accSys:GetPlayerData(Taraf,"pGold")
					accSys:SetPlayerData(Taraf,"pGold",tonumber(Gold) + GoldBonus)
					adminSys:OutPutChat("#00ff00[Referral-System]:#FFFFFF Player #FF0000"..getPlayerName(thePlayer).."#FFFFFF Az ID Moarefi Shoma Estefade Kard!",Taraf)
					adminSys:OutPutChat("#00ff00+ "..GoldBonus.."-Gold",Taraf)
				else
					local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
					local result, numrows = dbPoll(query, dbpTime)
					if (result and numrows > 0) then
						for index, row in pairs(result) do
							if tonumber(row["pID"]) == tonumber(tempReferral[thePlayer]) then
								local Gold = tonumber(row["pGold"])
								local query = dbQuery(accSys:getMySQLC(), "UPDATE accounts SET `pGold` = '"..tonumber(Gold) + GoldBonus.."' WHERE pID = '"..tonumber(row["pID"]).."';" )
								dbFree(query)
							end
						end
					end
					dbFree(query)
				end
			else
				accSys:SetPlayerData(thePlayer,"pReferral",tonumber(0))
			end
		else
			accSys:SetPlayerData(thePlayer,"pReferral",tonumber(0))
		end
		triggerClientEvent("closeInformationPage",thePlayer,thePlayer)
	end
end)