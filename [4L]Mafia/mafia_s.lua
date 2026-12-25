---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------
local accSys = exports["[4L]Accounts"]
local facSys = exports["[4L]Mafia"]
local miscSys = exports["[4L]Core"]

function getMafiaData(mafiaID,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM mafia;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["mID"]) == tonumber(mafiaID) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function setMafiaData(mafiaID,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `mafia` SET `"..data.."` = '"..value.."' WHERE `mID` = '"..mafiaID.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

function SetPlayerDataOffline(NamePlayer,data,value)
	local data = tostring(data)
	local myQH = dbQuery(accSys:getMySQLC(), "UPDATE `accounts` SET `"..data.."` = '"..value.."' WHERE `pName` = '"..NamePlayer.."'")
	if myQH then
		dbFree(myQH)
		return true
	else
		return false
	end
	return false
end

function GetPlayerDataOffline(pName,data)
	local data = tostring(data)
	local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
	local result, numrows = dbPoll(CheckQuery, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			if tonumber(row["pName"]) == tonumber(pName) then
				if row[data] then
					return row[data]
				end
			end
		end
	end
	dbFree(CheckQuery)
	return false
end

function isVehicleEmpty( vehicle )
	if not isElement( vehicle ) or getElementType( vehicle ) ~= "vehicle" then
		return true
	end

	local passengers = getVehicleMaxPassengers( vehicle )
	if type( passengers ) == 'number' then
		for seat = 0, passengers do
			if getVehicleOccupant( vehicle, seat ) then
				return false
			end
		end
	end
	return true
end

addCommandHandler("createmafia",function(thePlayer)
	if tonumber(accSys:GetPlayerData(thePlayer,"pLMafia")) == 0 then
		if tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) == 0 then
			if tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) == 0 then
				triggerClientEvent(thePlayer,"PanelCreateMafia",thePlayer)
			else
				exports["[4L]Notification"]:addNotification(thePlayer, "(Error): Shoma Dar Mafia Ozv Hastid!" , 'error')
			end
		else
			exports["[4L]Notification"]:addNotification(thePlayer, "(Error): Shoma Dar Mafia Hastid!" , 'error')
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Error): Shoma Mafia Darid!" , 'error')
	end
end)

addEvent("CreateMafia",true)
addEventHandler("CreateMafia",getRootElement(),function(client,mEsmMafia,mDescriptionMafia,mColorMafia1,mColorMafia2,mColorMafia3,mLogoMafia,mRank10,mRank9,mRank8,mRank7,mRank6,mRank5,mRank4,mRank3,mRank2,mRank1)
	if accSys:GetPlayerData(source,"pGold") >= 7500 then
		local mLeader = getPlayerName(source)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `mafia` SET `mName` = ?, `mDescription` = ?, `mR` = ?, `mG` = ?, `mB` = ?,`mLogo` = ?,`mMats` = ?, `mBank` = ?, `mScore` = ?, `mSlot` = ?, `mHQID` = ?, `mLeader` = ?, `mRank10` = ?, `mRank9` = ?, `mRank8` = ?, `mRank7` = ?, `mRank6` = ?, `mRank5` = ?, `mRank4` = ?, `mRank3` = ?, `mRank2` = ?, `mRank1` = ? , `mTime` = ? ",mEsmMafia,mDescriptionMafia,mColorMafia1,mColorMafia2,mColorMafia3,mLogoMafia,0,0,0,5,0,mLeader,mRank10,mRank9,mRank8,mRank7,mRank6,mRank5,mRank4,mRank3,mRank2,mRank1,72)			
		accSys:SetPlayerData(source,"pGold",(accSys:GetPlayerData(source,"pGold")) - 7500)
		exports["[4L]Notification"]:addNotification(source, "(Mafia-System): Mafia Ba Esm "..mEsmMafia.." Va Description "..mDescriptionMafia.." Va Rang "..mColorMafia1.." "..mColorMafia2.." "..mColorMafia3.." Va ID Logo "..mLogoMafia.." Create Shod" , 'success')
		dbFree(createSQL)
		accSys:SetPlayerData(source,"pLMafia", 1)
	else
		exports["[4L]Notification"]:addNotification(source, "(Error): Shoma Gold Kafi Nadarid!" , 'error')
	end
end)

MyMafiaTimer = {}
MyMafiaTedad = {}
function MyMafia(thePlayer)
	if MyMafiaTimer[thePlayer] then
		--exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Kami Sabr Konid!","error")
		return 
	end
	MyMafiaTimer[thePlayer] = setTimer(function(thePlayer)
		MyMafiaTimer[thePlayer] = nil
	end,5000,1,thePlayer)
	if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 then
		if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mAccept") >= 1 then
			triggerClientEvent(thePlayer,"PanelMyMafia",thePlayer)
			local IdMafiaPlayer = tonumber(accSys:GetPlayerData(thePlayer,"pMafia"))
			local LogoMafiaPlayer = getMafiaData(IdMafiaPlayer,"mLogo")
			local ScoreMafiaPlayer = getMafiaData(IdMafiaPlayer,"mScore")
			local NameMafiaPlayer = getMafiaData(IdMafiaPlayer,"mName")
			local DecMafiaPlayer = getMafiaData(IdMafiaPlayer,"mDescription")
	
			local Color1 = getMafiaData(IdMafiaPlayer,"mR")
			local Color2 = getMafiaData(IdMafiaPlayer,"mG")
			local Color3 = getMafiaData(IdMafiaPlayer,"mB")
			
			local MaterialMafiaPlayer = getMafiaData(IdMafiaPlayer,"mMats")
			
			local TimeMafia = getMafiaData(IdMafiaPlayer,"mTime")
			local SlotMafia = getMafiaData(IdMafiaPlayer,"mSlot")
			
			MyMafiaTedad[thePlayer] = 0
			local DBMafia = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(DBMafia, -1)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if tonumber(row["pMafia"]) == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
						MyMafiaTedad[thePlayer] = MyMafiaTedad[thePlayer] + 1
					end
				end
			end
			dbFree(DBMafia)
			
			triggerClientEvent("GetEtelaatMafia",thePlayer,thePlayer,LogoMafiaPlayer,ScoreMafiaPlayer,NameMafiaPlayer,DecMafiaPlayer,Color1,Color2,Color3,MaterialMafiaPlayer,TimeMafia,SlotMafia, tonumber(MyMafiaTedad[thePlayer]))
			triggerClientEvent("GetSettingMafia",thePlayer,thePlayer,TimeMafia,SlotMafia)
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					local pMafiaRank = row['pMafiaRank']
					local pName = row['pName']
					local pMafia = row['pMafia']
					local pMafiaRankName = getMafiaData(pMafia,"mRank"..pMafiaRank.."")
					if getPlayerFromName(row['pName']) then
						if pMafia == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
							triggerClientEvent("AddMafiaMemberOnList",thePlayer,thePlayer,pName,pMafiaRankName,"Online")
						end
					else
						if pMafia == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
							triggerClientEvent("AddMafiaMemberOnList",thePlayer,thePlayer,pName,pMafiaRankName,"Offline")
						end
					end
				end
				dbFree(query)
			end
		else
			outputChatBox("#ff0000(Mafia-System): Mafia Shoma Hanooz Accept Nashode Ast!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Mafia Nistid!",thePlayer,255,255,255,true)
	end
end
addCommandHandler("mymafia",MyMafia)

addEventHandler("onPlayerJoin",getRootElement(),function()
	bindKey(source,"F10","down",MyMafia)
end)
addEventHandler("onResourceStart",getRootElement(),function()
	for index,allplayers in ipairs(getElementsByType("player")) do
		bindKey(allplayers,"F10","down",MyMafia)
	end
end)

addEvent("TamdidMafia",true)
addEventHandler("TamdidMafia",getRootElement(),function()
	local idm = accSys:GetPlayerData(source,"pMafia")
	if accSys:GetPlayerData(source,"pGold") >= 2000 then
		if accSys:GetPlayerData(source,"pMafiaRank") >= 9 then
			TimeMafia = getMafiaData(idm,"mTime")
			setMafiaData(idm,"mTime",TimeMafia + 720)
			accSys:SetPlayerData(source,"pGold",(accSys:GetPlayerData(source,"pGold")) - 2000)
			outputChatBox("#ff0000(Mafia-System): #ffffffMafia Shoma Baraye #ff000030 Rooz (720h) #ffffffTamdid Shod",source,255,255,255,true)
		else
			outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",source,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Gold Kafi Nadarid!",source,255,255,255,true)
	end
end)

addEvent("Slot10",true)
addEventHandler("Slot10",getRootElement(),function()
	local idm = accSys:GetPlayerData(source,"pMafia")
	if accSys:GetPlayerData(source,"pGold") >= 2000 then
		if accSys:GetPlayerData(source,"pMafiaRank") >= 9 then
			setMafiaData(idm,"mSlot",10)
			accSys:SetPlayerData(source,"pGold",(accSys:GetPlayerData(source,"pGold")) - 2000)
			outputChatBox("#ff0000(Mafia-System): #ffffffSlot Mafia Shoma Be #ff000010 #ffffffErtegha Yaft",source,255,255,255,true)
		else
			outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",source,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Gold Kafi Nadarid!",source,255,255,255,true)
	end
end)

addEvent("Slot25",true)
addEventHandler("Slot25",getRootElement(),function()
	local idm = accSys:GetPlayerData(source,"pMafia")
	if accSys:GetPlayerData(source,"pGold") >= 2000 then
		if accSys:GetPlayerData(source,"pMafiaRank") >= 9 then
			setMafiaData(idm,"mSlot",25)
			accSys:SetPlayerData(source,"pGold",(accSys:GetPlayerData(source,"pGold")) - 5000)
			outputChatBox("#ff0000(Mafia-System): #ffffffSlot Mafia Shoma Be #ff000025 #ffffffErtegha Yaft",source,255,255,255,true)
		else
			outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",source,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Gold Kafi Nadarid!",source,255,255,255,true)
	end
end)

addCommandHandler("mafias",function(thePlayer)
	triggerClientEvent(thePlayer,"PanelMafias",thePlayer)
	local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM mafia;" )
	local result, numrows = dbPoll(query, 500)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local mID = row['mID']
			local mName = row['mName']
			local mScore = row['mScore']
			local mLeader = row['mLeader']
			local mDescription = row['mDescription']
			local mMats = row['mMats']
			local mR = row['mR']
			local mG = row['mG']
			local mB = row['mB']
			triggerClientEvent("AddMafiasInList",thePlayer,thePlayer,mID,mName,mScore,mLeader,mDescription,mMats,mR,mG,mB)
		end
		dbFree(query)
	end
end)

fixtimer = {}

addCommandHandler("mafiacard",function(thePlayer,cmd,idmafia)
	if fixtimer[thePlayer] then
		exports["[4L]Notification"]:addNotification(thePlayer,"Lotfan Spam Nakonid!","error")
		return 
	end	
	fixtimer[thePlayer] = setTimer(function(thePlayer)
		fixtimer[thePlayer] = nil
	end,10000,1,thePlayer)
	local idm = tonumber(idmafia)
	if getMafiaData(idm,"mAccept") >= 1 then
		if getMafiaData(idmafia,"mTime") == 0 then
			outputChatBox("#ff0000(Error): In Mafia Disable Ast!",thePlayer,255,255,255,true)
		else
			triggerClientEvent(thePlayer,"PanelMafiaCard",thePlayer)
			local IdMafiaPlayer = tonumber(accSys:GetPlayerData(thePlayer,"pMafia"))
			local LogoMafiaPlayer = getMafiaData(idm,"mLogo")
			local ScoreMafiaPlayer = getMafiaData(idm,"mScore")
			local NameMafiaPlayer = getMafiaData(idm,"mName")
			local DecMafiaPlayer = getMafiaData(idm,"mDescription")
			local Color1 = getMafiaData(idm,"mR")
			local Color2 = getMafiaData(idm,"mG")
			local Color3 = getMafiaData(idm,"mB")
			triggerClientEvent("GetDataMafiaCard",thePlayer,thePlayer,LogoMafiaPlayer,ScoreMafiaPlayer,NameMafiaPlayer,DecMafiaPlayer,Color1,Color2,Color3)
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					local pName = row['pName']
					local pMafia = row['pMafia']
					if pMafia == idm then
						triggerClientEvent("AddMafiaCardMember",thePlayer,thePlayer,pName)
					end
				end
				dbFree(query)
			end
		end
	else
		outputChatBox("#ff0000(Mafia-System): In Mafia Hanooz Accept Nashode Ast!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("fixmafia",function(thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 then
		local idmafia = table.concat ( { ... }, " " )
		if ... then
			if getMafiaData(idmafia,"mAccept") >= 1 then
				if (getPlayerName(thePlayer)) == (getMafiaData(idmafia,"mLeader")) then
					if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
						outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
					else
						local mafianame = getMafiaData(idmafia,"mName")
						local HouseID = accSys:GetPlayerData(thePlayer,"pHouse")
						local SkinID = accSys:GetPlayerData(thePlayer,"pSkin")
						setMafiaData(idmafia,"mHQID",HouseID)
						setMafiaData(idmafia,"mSkin",SkinID)
						accSys:SetPlayerData(thePlayer,"pMafiaRank", 10)
						accSys:SetPlayerData(thePlayer,"pMafiaName", mafianame)
						accSys:SetPlayerData(thePlayer,"pMafia", idmafia)
						outputChatBox("#ff0000(Mafia-System): #ffffffShoma Mafia #ff0000"..mafianame.." #ffffffBa ID #ff0000"..idmafia.." #ffffffRa Fix Kardid",thePlayer,255,255,255,true)
					end
				else
					outputChatBox("#ff0000(Error): Shoma Leader In Mafia Nistid!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#ff0000(Mafia-System): Mafia Shoma Hanooz Accept Nashode Ast!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ffffffBezan : /fixmafia (ID Mafia)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("id", function(thePlayer,cmd,target) 
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			local imp = tonumber(accSys:GetPlayerData(taraf,"pMafia"))
			if imp >= 1 then
				if getMafiaData(imp,"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia In Player Disable Ast!",thePlayer,255,255,255,true)
				else
					local idmafiaplayer = accSys:GetPlayerData(taraf,"pMafia")
					local esmmafiaplayer = accSys:GetPlayerData(taraf,"pMafiaName")
					local rankplayer = accSys:GetPlayerData(taraf,"pMafiaRank")
					if rankplayer <= 8 then
						outputChatBox("#ffffffMafia : "..esmmafiaplayer.." ("..idmafiaplayer..") | Rank : "..rankplayer.."",thePlayer,255,255,255,true)
					elseif rankplayer == 10 then
						outputChatBox("#ffffffMafia : "..esmmafiaplayer.." ("..idmafiaplayer..") | Rank : Leader",thePlayer,255,255,255,true)
					elseif rankplayer == 9 then
						outputChatBox("#ffffffMafia : "..esmmafiaplayer.." ("..idmafiaplayer..") | Rank : Sub-Leader",thePlayer,255,255,255,true)
					end
				end
			end
		end
	end
end)

addCommandHandler("setmcolor", function(thePlayer,cmd,target,Hexx,r,g,b)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 then 
		if target and tonumber(Hexx) then
			local idmm = tonumber(Hexx)
			if idmm >= 0 then
				if getMafiaData(idmm,"mAccept") >= 1 then
					if getMafiaData(idmm,"mTime") == 0 then
						outputChatBox("#ff0000(Error): In Mafia Disable Ast!",thePlayer,255,255,255,true)
					else
						if (getPlayerName(thePlayer)) == (getMafiaData(idmm,"mLeader")) then
						local esmmaf = getMafiaData(idmm,"mName")
							if r == nil or r > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Mafia-System) Color [ R ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
							setMafiaData(idmm,"mR", r)
							if g == nil or g > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Mafia-System) Color [ G ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
							setMafiaData(idmm,"mG", g)
							if b == nil or b > "255" then exports["[4L]Notification"]:addNotification(thePlayer, "(Mafia-System) Color [ B ] Bayad Beyn [0-255] Bashad!" , 'error') return false end
							setMafiaData(idmm,"mB", b)
							exports["[4L]Notification"]:addNotification(thePlayer, "(Mafia-System) Color Mafia "..esmmaf.." Be R = "..r.." G = "..g.." B = "..b.." Set Shod!" , 'success')
						else
							outputChatBox("#ff0000(Error): Shoma Leader In Mafia Nistid!",thePlayer,255,255,255,true)
						end
					end
				else
					outputChatBox("#ff0000(Mafia-System): Mafia Shoma Hanooz Accept Nashode Ast!",thePlayer,255,255,255,true)
				end
			else
				outputChatBox("#ff0000(Error): In Adad Eshtebah Ast!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ffffffBezan : /setmcolor (ID Mafia) (ID Mafia) [R (0-255)] [G (0-255)] [B (0-255)]",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)
MafiaTedad = {}
addCommandHandler("minv",function(thePlayer,cmd,target)
	if target then
		local taraf = miscSys:findPlayer(thePlayer,target)
		if taraf then
			local mp = tonumber(accSys:GetPlayerData(taraf,"pMafia"))
			if mp <= 1 then
			local mf = tonumber(accSys:GetPlayerData(taraf,"pMafia"))
			if mf >= 1 then
				outputChatBox("#ff0000(Mafia-System): In Player Ozv Mafia Ast!",thePlayer,255,255,255,true)
			else
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					local ss3 = accSys:GetPlayerData(thePlayer,"pMafia")
					if getMafiaData(ss3,"mAccept") >= 1 then
						local x,y,z = getElementPosition(thePlayer)
						local tx,ty,tz = getElementPosition(taraf)
						local dis = getDistanceBetweenPoints3D(tx,ty,tz,x,y,z)
						if dis >= 5 then
							outputChatBox("#ff0000(Error): In Player Dar Nazdiki Shoma Nist!",taraf,255,255,255,true)
						else
							MafiaTedad[thePlayer] = 0
							local DBMafia = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
							local result, numrows = dbPoll(DBMafia, -1)
							if (result and numrows > 0) then
								for index, row in pairs(result) do
									if tonumber(row["pMafia"]) == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
										MafiaTedad[thePlayer] = MafiaTedad[thePlayer] + 1
									end
								end
							end
							dbFree(DBMafia)
							if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mSlot") >= MafiaTedad[thePlayer] then
								local idmp = accSys:GetPlayerData(thePlayer,"pMafia")
								local emp = accSys:GetPlayerData(thePlayer,"pMafiaName")
								accSys:SetPlayerData(taraf,"pMafiaRank", 1)
								accSys:SetPlayerData(taraf,"pMafiaName", emp)
								accSys:SetPlayerData(taraf,"pMafia", idmp)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma Player #ff0000"..getPlayerName(taraf).." #ffffffBe Mafia #ff0000"..emp.." ("..idmp..") #ffffffInvite Kardid.",thePlayer,255,255,255,true)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma Tavasote Player #ff0000"..getPlayerName(thePlayer).." #ffffffBe Mafia #ff0000"..emp.." ("..idmp..") #ffffffInvite Shodid.",taraf,255,255,255,true)
							else
								outputChatBox("#ff0000(Mafia-System): #ffffffSlot Mafia Shoma Por Ast!",thePlayer,255,255,255,true)
							end
						end
					else
						outputChatBox("#ff0000(Mafia-System): Mafia Shoma Hanooz Accept Nashode Ast!",thePlayer,255,255,255,true)
					end
				end
			end
			else
				outputChatBox("#ff0000(Error): In Player Ozv Mafia Ast!",thePlayer,255,255,255,true)
			end
		end
	else
		outputChatBox("Bezan : /minv (ID Player)",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("acceptmafia", function(thePlayer,cmd,...)
	if  accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
		local mafiaacceptid = table.concat ( { ... }, " " )
		if ... then 
			setMafiaData(mafiaacceptid,"mAccept", 1)
			local mafiaacceptname = getMafiaData(mafiaacceptid,"mName")
			outputChatBox("#ff0000(Mafia-System): #ffffffShoma Mafia #ff0000"..mafiaacceptname.." #ffffffRa Accept Kardid.",thePlayer,255,255,255,true)
		else
			outputChatBox("#ffffffBezan : /acceptmafia (ID Mafia)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("deletemafia", function (thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 then 
		local idmafia = table.concat ( { ... }, " " )
		if ... then
			if (getPlayerName(thePlayer)) == (getMafiaData(idmafia,"mLeader")) then
				local mafianame = getMafiaData(idmafia,"mName")
				accSys:SetPlayerData(thePlayer,"pMafiaRank", 0)
				accSys:SetPlayerData(thePlayer,"pMafiaName", 0)
				accSys:SetPlayerData(thePlayer,"pMafia", 0)
				accSys:SetPlayerData(thePlayer,"pLMafia", 0)
				local Query = dbQuery(accSys:getMySQLC(), "DELETE FROM mafia WHERE mID = '"..idmafia.."';")
				dbFree(Query)
				local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
				local result, numrows = dbPoll(query, 500)
				if (result and numrows > 0) then
					for index, row in pairs(result) do
						local pMafiaRank = row['pMafiaRank']
						local pName = row['pName']
						local pMafia = row['pMafia']
						local pMafiaName = row['pMafiaName']
						local NameM = getPlayerFromName(pName)
						if pMafia == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
							SetPlayerDataOffline(pName,"pMafia",0)
							SetPlayerDataOffline(pName,"pMafiaRank",0)
							SetPlayerDataOffline(pName,"pMafiaName",0)
						end
					end
					dbFree(query)
				end
				outputChatBox("#ff0000(Mafia-System): #ffffffShoma Mafia #ff0000"..mafianame.." #ffffffBa ID #ff0000"..idmafia.." #ffffffRa Delete Kardid",thePlayer,255,255,255,true)
			else
				outputChatBox("#ff0000(Error): Shoma Leader In Mafia Nistid!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ffffffBezan : /deletemafia (ID Mafia)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("mleave",function(thePlayer)
	local mp = tonumber(accSys:GetPlayerData(thePlayer,"pMafia"))
	if mp >= 1 then
		accSys:SetPlayerData(thePlayer,"pMafiaRank", 0)
		accSys:SetPlayerData(thePlayer,"pMafiaName", 0)
		accSys:SetPlayerData(thePlayer,"pMafia", 0)
		outputChatBox("#ff0000(Mafia-System): #ffffffShoma Az Mafia Khod Leave Dadid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Error): Shoma Ozv Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addEvent("KickPlayer",true)
addEventHandler("KickPlayer",getRootElement(),function(thePlayer,target)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
		local taraf = miscSys:findPlayer(thePlayer,getPlayerFromName(target))
		if taraf then
			if accSys:GetPlayerData(thePlayer,"pMafia") == accSys:GetPlayerData(taraf,"pMafia") then
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					accSys:SetPlayerData(taraf,"pMafiaRank", 0)
					accSys:SetPlayerData(taraf,"pMafiaName", 0)
					accSys:SetPlayerData(taraf,"pMafia", 0)
					outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..getPlayerName(taraf).." #ffffffRa Az Mafia Khod Kick Kardid.",thePlayer,255,255,255,true)
					outputChatBox("#ff0000(Mafia-System): #ffffffShoma Az Mafia Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffKick Shodid.",taraf,255,255,255,true)
				end
			else
				outputChatBox("#ff0000(Error): In Player Dar Mafia Shoma Nist!",thePlayer,255,255,255,true)
			end
		else
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
						outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
					else
						local pName = row['pName']
						local pMafiaRank = row['pMafiaRank']
						local NameM = getPlayerFromName(pName)
						if pName == target and pMafiaRank <= 9 then
							SetPlayerDataOffline(pName,"pMafiaRank",0)
							SetPlayerDataOffline(pName,"pMafiaName",0)
							SetPlayerDataOffline(pName,"pMafia",0)
							outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..pName.." #ffffffRa Az Mafia Khod Kick Kardid.",thePlayer,255,255,255,true)
						end
					end
				end
				dbFree(query)
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addEvent("PromotePlayer",true)
addEventHandler("PromotePlayer",getRootElement(),function(thePlayer,target)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
		local taraf = miscSys:findPlayer(thePlayer,getPlayerFromName(target))
		if taraf then
			if accSys:GetPlayerData(thePlayer,"pMafia") == accSys:GetPlayerData(taraf,"pMafia") then
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					if tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")) >= 1 and tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")) <= 8 then
						accSys:SetPlayerData(taraf,"pMafiaRank",tonumber(accSys:GetPlayerData(taraf,"pMafiaRank"))+1)
						outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..getPlayerName(taraf).." #ffffffRa Az Mafia Khod Be Rank "..tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")).." Promote Kardid.",thePlayer,255,255,255,true)
						outputChatBox("#ff0000(Mafia-System): #ffffffShoma Az Mafia Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffBe Rank "..tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")).." Promote Shodid.",taraf,255,255,255,true)
					else
						outputChatBox("#ff0000(Error): Rank In Player Nemitavanad Bishtar Az In Promote Shavad!",thePlayer,255,255,255,true)
					end
				end
			else
				outputChatBox("#ff0000(Error): In Player Dar Mafia Shoma Nist!",thePlayer,255,255,255,true)
			end
		else
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
						outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
					else
						local pName = row['pName']
						local pMafiaRank = row['pMafiaRank']
						local NameM = getPlayerFromName(pName)
						if pName == target then
							if pMafiaRank >= 1 and pMafiaRank <= 8 then
								SetPlayerDataOffline(pName,"pMafiaRank",pMafiaRank+1)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..pName.." #ffffffRa Az Mafia Khod Be Rank "..tonumber(row['pMafiaRank']+1).." Promote Kardid.",thePlayer,255,255,255,true)
							else
								outputChatBox("#ff0000(Error): Rank In Player Nemitavanad Bishtar Az In Promote Shavad!!",thePlayer,255,255,255,true)
							end
						end
					end
				end
				dbFree(query)
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addEvent("DemotePlayer",true)
addEventHandler("DemotePlayer",getRootElement(),function(thePlayer,target)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
		local taraf = miscSys:findPlayer(thePlayer,getPlayerFromName(target))
		if taraf then
			if accSys:GetPlayerData(thePlayer,"pMafia") == accSys:GetPlayerData(taraf,"pMafia") then
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					if tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")) >= 1 and tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")) <= 8 then
						accSys:SetPlayerData(taraf,"pMafiaRank",tonumber(accSys:GetPlayerData(taraf,"pMafiaRank"))-1)
						outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..getPlayerName(taraf).." #ffffffRa Az Mafia Khod Be Rank "..tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")).." Demote Kardid.",thePlayer,255,255,255,true)
						outputChatBox("#ff0000(Mafia-System): #ffffffShoma Az Mafia Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffBe Rank "..tonumber(accSys:GetPlayerData(taraf,"pMafiaRank")).." Demote Shodid.",taraf,255,255,255,true)
					else
						outputChatBox("#ff0000(Error): Rank In Player Nemitavanad Bishtar Az In Demote Shavad!",thePlayer,255,255,255,true)
					end
				end
			else
				outputChatBox("#ff0000(Error): In Player Dar Mafia Shoma Nist!",thePlayer,255,255,255,true)
			end
		else
			local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(query, 500)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
						outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
					else
						local pName = row['pName']
						local pMafiaRank = row['pMafiaRank']
						local NameM = getPlayerFromName(pName)
						if pName == target then
							if pMafiaRank >= 2 and pMafiaRank <= 9 and pMafiaRank < accSys:GetPlayerData(thePlayer,"pMafiaRank") then
								SetPlayerDataOffline(pName,"pMafiaRank",pMafiaRank-1)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..pName.." #ffffffRa Az Mafia Khod Be Rank "..tonumber(row['pMafiaRank']-1).." Demote Kardid.",thePlayer,255,255,255,true)
							else
								outputChatBox("#ff0000(Error): Rank In Player Nemitavanad Bishtar Az In Demote Shavad!",thePlayer,255,255,255,true)
							end
						end
					end
				end
				dbFree(query)
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setmrank",function(thePlayer,cmd,target,meghdar)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
		if target then
			local taraf = miscSys:findPlayer(thePlayer,target)
			if taraf then
				if accSys:GetPlayerData(thePlayer,"pMafia") == accSys:GetPlayerData(taraf,"pMafia") then
					if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
						outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
					else
						local mghdr = tonumber(meghdar)
						if mghdr then
							if mghdr >= 1 and mghdr <= 9 then
								local RankMafia = accSys:GetPlayerData(thePlayer,"pMafiaRank")
								accSys:SetPlayerData(taraf,"pMafiaRank", mghdr)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma #ff0000"..getPlayerName(taraf).." #ffffffRa Be Rank #ff0000"..mghdr.." #ffffffSet Kardid.",thePlayer,255,255,255,true)
								outputChatBox("#ff0000(Mafia-System): #ffffffShoma Az Mafia Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffBe Rank #ff0000"..mghdr.." #ffffffSet Shodid.",taraf,255,255,255,true)
							else
								outputChatBox("#ff0000(Error): Chenin Ranki Vojood Nadarad!",thePlayer,255,255,255,true)
							end
						end
					end
				else
					outputChatBox("#ff0000(Error): In Player Ozv Mafia Shoma Nist!",thePlayer,255,255,255,true)
				end
			end
		else
			outputChatBox("Bezan: /"..cmd.." (ID) (Adad Rank)",thePlayer,205,205,205,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("racceptmafia", function (thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then 
		local idmafia = table.concat ( { ... }, " " )
		if ... then
			local mafianame = getMafiaData(idmafia,"mName")
			local Query = dbQuery(accSys:getMySQLC(), "DELETE FROM mafia WHERE mID = '"..idmafia.."';")
			dbFree(Query)
			outputChatBox("#ff0000(Mafia-System): #ffffffShoma Mafia #ff0000"..mafianame.." #ffffffBa ID #ff0000"..idmafia.." #ffffffRa Accept Nakardid!",thePlayer,255,255,255,true)
		else
			outputChatBox("#ffffffBezan : /racceptmafia (ID Mafia)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("takeleaderm", function (thePlayer,cmd,...)
	if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then 
		local esmplayer = table.concat ( { ... }, " " )
		if ... then
			SetPlayerDataOffline(esmplayer,"pLMafia", 0)
			outputChatBox("#ff0000(Mafia-System): #ffffffShoma Leaderi Mafia Ra Az #ff0000"..esmplayer.." #ffffffGereftid!",thePlayer,255,255,255,true)
		else
			outputChatBox("#ffffffBezan : /takeleaderm (Esm Player)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setmgarage",function(thePlayer,cmd,idmafia)
	local idm = tonumber(idmafia)
	if idm then
		if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
			local x,y,z = getElementPosition(thePlayer)
			setMafiaData(idm,"mPutX", x)
			setMafiaData(idm,"mPutY", y)
			setMafiaData(idm,"mPutZ", z)
			outputChatBox("#ff0000(Mafia-System): #ffffffMakan Put Mafia ID #FF0000"..idm.." #ffffffDar #ff0000"..x..", "..y..", "..z.." #ffffffSet Shod.",thePlayer,255,255,255,true)
		else
			outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ffffffBezan: /setmgarage (ID Mafia)",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setmskin",function(thePlayer,cmd,idmafia,idskin)
	local idm = tonumber(idmafia)
	if idm then
		local ids = tonumber(idskin)
		if ids then
			if accSys:GetPlayerData(thePlayer,"pAdmin") >= 13 then
				setMafiaData(idm,"mSkin", ids)
				outputChatBox("#ff0000(Mafia-System): #ffffffSkin Mafia ID #FF0000"..idm.." #ffffffDar #ff0000"..ids.." #ffffffSet Shod.",thePlayer,255,255,255,true)
			else
				outputChatBox("#ff0000(Error): Shoma Dastresi Be In CMD Nadarid!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ffffffBezan: /setmskin (ID Mafia) (ID Skin)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ffffffBezan: /setmskin (ID Mafia) (ID Skin)",thePlayer,255,255,255,true)
	end
end)

function Mafiachat(thePlayer,cmd,...)
	local mafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if mafia >= 1 then
		if ... then
			local Text = table.concat({...}," ")
			if #Text <= 60 then
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					R = getMafiaData(mafia,"mR")
					G = getMafiaData(mafia,"mG")
					B = getMafiaData(mafia,"mB")
					for index,allplayers in ipairs(getElementsByType("player")) do
						if getElementData(allplayers,"loggedIn") == true then
							if tonumber(accSys:GetPlayerData(allplayers,"pMafia")) == mafia or getElementData(allplayers,"inFZP") == true then
								outputChatBox("<< ["..getMafiaData(mafia,"mRank"..accSys:GetPlayerData(thePlayer,"pMafiaRank").."").."] #cccccc"..getPlayerName(thePlayer)..": #ffffff"..Text.." #dddddd>>",allplayers,R,G,B,true)
							end
						end
					end
				end
			else
				outputChatBox("#ff0000(Error): Matne Shoma Boland Ast!",thePlayer,255,255,255,true)
			end
		else
			outputChatBox("#ffffffBezan: /"..cmd.." (Text)",thePlayer,255,255,255,true)
		end
	else
		outputChatBox("#ff0000(Error): Shoma Nemitavanid Az In Cmd Estefade Konid!",thePlayer,255,255,255,true)
	end
end
addCommandHandler("mafia",Mafiachat,false,false)
addCommandHandler("Mafia",Mafiachat,false,false)
addEventHandler("onPlayerJoin",getRootElement(),function()
	unbindKey(source,"Y","down","chatbox")
	bindKey(source,"Y","down","chatbox","Mafia")
end)
addEventHandler("onResourceStart",getRootElement(),function()
	for index,allplayers in ipairs(getElementsByType("player")) do
		unbindKey(allplayers,"Y","down","chatbox")
		bindKey(allplayers,"Y","down","chatbox","Mafia")
	end
end)

PardakhtTimer = {}
MafiaPLTedad = {}

addEvent("PardakhtMat",true)
addEventHandler("PardakhtMat",getRootElement(),function()
	if PardakhtTimer[source] then
		exports["[4L]Notification"]:addNotification(source,"Lotfan Kami Sabr Konid!","error")
		return 
	end
		
	PardakhtTimer[source] = setTimer(function(source)
		PardakhtTimer[source] = nil
	end,2000,1,source)
	if accSys:GetPlayerData(source,"pLMafia") >= 1 or accSys:GetPlayerData(source,"pMafiaRank") >= 9 then
		if getMafiaData(accSys:GetPlayerData(source,"pMafia"),"mTime") == 0 then
			outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",source,255,255,255,true)
		else
			MafiaPLTedad[source] = 0
			local DBMafia = dbQuery(accSys:getMySQLC(), "SELECT * FROM accounts;" )
			local result, numrows = dbPoll(DBMafia, -1)
			if (result and numrows > 0) then
				for index, row in pairs(result) do
					if tonumber(row["pMafia"]) == tonumber(accSys:GetPlayerData(source,"pMafia")) then
						if getPlayerFromName(row['pName']) then
							MafiaPLTedad[source] = MafiaPLTedad[source] + 1
						end
					end
				end
			end
			dbFree(DBMafia)
		
			for index,allpl in ipairs(getElementsByType("player")) do
				if getElementData(allpl, "loggedIn") == true then
					if tonumber(accSys:GetPlayerData(allpl,"pMafia")) == tonumber(accSys:GetPlayerData(source,"pMafia")) then
						local IDMafia = accSys:GetPlayerData(source,"pMafia")
						local MatMafia = getMafiaData(IDMafia,"mMats")
						if MatMafia >= 1 then
							accSys:SetPlayerData(allpl,"pMats", tonumber(MatMafia/MafiaPLTedad[source]) + tonumber(accSys:GetPlayerData(allpl,"pMats")))
							outputChatBox("#ff0000(Mafia-System): #ffffffPlayer #ff0000"..getPlayerName(source).." #ffffffMaterial Haye HQ Ra Beyn Hame Pakhsh Kard.",allpl,255,255,255,true)
							outputChatBox("#ff0000(Mafia-System): #ffffffShoma Meghdar #ff0000"..tonumber(MatMafia/MafiaPLTedad[source]).." #ffffffMaterial Daryaft Kardid.",allpl,255,255,255,true)
							setTimer(function()
								setMafiaData(IDMafia,"mMats",0)
							end,1500,1)
						else
							outputChatBox("#ff0000(Mafia-System): #ffffffHich Mahmole'e Dar HQ Vojood Nadarad!",source,255,255,255,true)
						end
					end
				end
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",source,255,255,255,true)
	end
end)

addCommandHandler("setgarage",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 then
		local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
		local result, numrows = dbPoll(CheckQueryG, 500)
		local id1 = accSys:GetPlayerData(thePlayer,"pHouse")
		if id1 then
			for index, row in pairs(result) do
				id2 = row['ID']  
				if  tonumber(id1)==tonumber(id2) then  
					local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
					local x,y,zr = getElementPosition(thePlayer)
					local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
					if dis < 20 then
						if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
							outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
						else
							local z = zr+0.2
							local idm = accSys:GetPlayerData(thePlayer,"pMafia")
							setMafiaData(idm,"mPutX", x)
							setMafiaData(idm,"mPutY", y)
							setMafiaData(idm,"mPutZ", z)
							setMafiaData(idm,"mGarageX", x)
							setMafiaData(idm,"mGarageY", y)
							setMafiaData(idm,"mGarageZ", z+1000)
							outputChatBox("#ff0000(Mafia-System): #ffffffMakan Garage Mafia Khod Ra Dar #ff0000"..x..", "..y..", "..z.." #ffffffSet Kardid.",thePlayer,255,255,255,true)
						end
					else
						outputChatBox("#ff0000(Mafia-System): #ffffffFasele Shoma Az Khane Khod Bishtar Az #ff000020 #ffffffMetr Ast.",thePlayer,255,255,255,true)
					end
				end
			end
		end	
		dbFree(CheckQueryG)
	else
		outputChatBox("#ff0000(Error): Shoma Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setskinmafia",function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
		for index,allpl in ipairs(getElementsByType("player")) do
			if tonumber(accSys:GetPlayerData(allpl,"pMafia")) == tonumber(accSys:GetPlayerData(thePlayer,"pMafia")) then
				if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
					outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
				else
					local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
					local SkinMafia = getMafiaData(IDMafia,"mSkin")
					accSys:SetPlayerData(allpl,"pSkin",SkinMafia)
					setElementModel(allpl,SkinMafia)
					outputChatBox("#ff0000(Mafia-System): #ffffffLeader #ff0000"..getPlayerName(thePlayer).." #ffffffSkin Azaye Mafia Ra Set Dad.",allpl,255,255,255,true)
				end
			end
		end
	else
		outputChatBox("#ff0000(Error): Shoma Leader/Co-Leader Mafia Nistid!",thePlayer,255,255,255,true)
	end
end)

addCommandHandler("setspawnmafia",function(thePlayer)
	if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
		outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
	else
		accSys:SetPlayerData(thePlayer,"pSpawn",4)
		outputChatBox("#ff0000(Mafia-System): #ffffffSpawn Shoma Be HQ Mafia Set Shod.",thePlayer,255,255,255,true)
	end
end)


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
addEvent("VoroodBeGarage",true)
addEventHandler("VoroodBeGarage",root,function(thePlayer)
	local i = accSys:GetPlayerData(thePlayer,"pMafia")
	local x = getMafiaData(i,"mPutX")
	local y = getMafiaData(i,"mPutY")
	local z = getMafiaData(i,"mPutZ")
	local x2,y2,z2 = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(x2,y2,z2,x,y,z)
	if accSys:GetPlayerData(thePlayer,"pWanted") >= 1 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Tahte Taghib Hastid!",thePlayer,255,255,255,true)
	else
		if accSys:GetPlayerData(thePlayer,"pMafia") == getMafiaData(i,"mID") then
		if dis >= 10 then
			outputChatBox("#ff0000(Garage): #ffffffIn Garage Mafia Shoma Nist!",thePlayer,255,255,255,true)
		else
			if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
				outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
			else
				local theVehicle = getPedOccupiedVehicle (thePlayer)
				if isPedInVehicle(thePlayer) then
					if not getElementData(theVehicle, "MafiaVeh") == true then return false end
					setElementPosition(theVehicle,x,y,z+994)
					outputChatBox("#ff0000(Garage): #ffffffBaraye Khorooj Az Garage Az Dastoor #ff0000/tp #ffffffEstefade Konid.",thePlayer,255,255,255,true)
				else
					setElementPosition(thePlayer,x,y,z+994)
					outputChatBox("#ff0000(Garage): #ffffffBaraye Khorooj Az Garage Az Dastoor #ff0000/tp #ffffffEstefade Konid.",thePlayer,255,255,255,true)
				end
			end
		end
		else
			outputChatBox("#ff0000(Garage): #ffffffIn Garage Mafia Shoma Nist!",thePlayer,255,255,255,true)
		end
	end
end)

local Object = {}
local Pickup = {}

addEventHandler("onResourceStart",getResourceRootElement(),function(thePlayer)
	for i = 1,500 do
		local x = getMafiaData(i,"mGarageX")
		local y = getMafiaData(i,"mGarageY")
		local z = getMafiaData(i,"mGarageZ") -- Z - 6 Kon
		if z == 0 then
		else
			Object[i] = createObject(3060,x,y,z)
		end
	end
end)

addEventHandler("onResourceStart",getResourceRootElement(),function(thePlayer)
	for i = 1,500 do
		local x = getMafiaData(i,"mPutX")
		local y = getMafiaData(i,"mPutY")
		local z = getMafiaData(i,"mPutZ")
		if z == 0 then
		else
			Pickup[i] = createPickup(x,y,z,3,1860,0)
			addEventHandler("onPickupHit",Pickup[i],function(thePlayer)
				triggerClientEvent(thePlayer,"PanelGarageMafiaVorood",thePlayer)
			end)
			addEventHandler("onPickupLeave",Pickup[i],function(thePlayer)
				triggerClientEvent(thePlayer,"PanelGarageMafiaVoroodClose",thePlayer)
			end)
		end
	end
end)
addCommandHandler("tp",function(thePlayer)
	local x,y,z = getElementPosition(thePlayer)
	if z >= 950 then
		local idm = accSys:GetPlayerData(thePlayer,"pMafia")
		local x = getMafiaData(idm,"mPutX")
		local y = getMafiaData(idm,"mPutY")
		local z = getMafiaData(idm,"mPutZ")
		
		local x3 = getMafiaData(idm,"mGarageX")
		local y3 = getMafiaData(idm,"mGarageY")
		local z3 = getMafiaData(idm,"mGarageZ")
		
		local x2,y2,z2 = getElementPosition(thePlayer)
		local dis = getDistanceBetweenPoints3D(x2,y2,z2,x3,y3,z3)
		local theVehicle = getPedOccupiedVehicle (thePlayer)
		if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
			outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
		else
		if dis >= 50 then
			outputChatBox("#ff0000(Garage): #ffffffIn Garage Mafia Shoma Nist!",thePlayer,255,255,255,true)
		else
		if isPedInVehicle(thePlayer) then
			if not getElementData(theVehicle, "MafiaVeh") == true then return false end
			setElementPosition(theVehicle,x,y+5,z)
			setElementRotation(theVehicle,0,0,0)
		else
			setElementPosition(thePlayer,x,y+5,z)
			setElementRotation(thePlayer,0,0,0)
		end
		end
		end
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Dar Garage Nistid!",thePlayer,255,255,255,true)
	end
end)


local dbpTime = 500
function CreateMafiaCars()
local query = dbQuery(accSys:getMySQLC(), "SELECT * FROM mafiavehicles;" )
local result, numrows = dbPoll(query, dbpTime)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			local ID = row['ID']
			local MafiaID = row['MafiaID']
			local Model = row['Model']
			local MafiaName = row['MafiaName']
			local x = row['ParkX']
			local y = row['ParkY']
			local z = row['ParkZ']
			local rX = row['ParkRotX']
			local rY = row['ParkRotY']
			local rZ = row['ParkRotZ']
			local Plate = row['Plate']
			local r = row['R']
			local g = row['G']
			local b = row['B']
			local MafiaVeh = createVehicle ( tonumber(Model), tonumber(x), tonumber(y), tonumber(z), tonumber(rX), tonumber(rY), tonumber(rZ))
			setElementData( MafiaVeh, "MafiaVeh", true)
			setElementData( MafiaVeh, "MafiaID", tonumber(MafiaID))
			setElementData( MafiaVeh, "MafiaName", MafiaName)
			setElementData( MafiaVeh, "Plate", Plate)
			setVehicleColor( MafiaVeh, r, g, b)
		end
	end
dbFree(query)
end
CreateMafiaCars()


addEventHandler ( "onVehicleStartEnter", getRootElement(),
function ( player, seat, jacked ) 
	if seat == 0 then
		if not getElementData(source, "MafiaVeh") == true then return false end
		local vehid = getElementID ( source )
		if tonumber(accSys:GetPlayerData(player, "pMafia")) ~= tonumber(getElementData(source, "MafiaID")) then
			cancelEvent()
			outputChatBox ( "#ff0000(Garage): #ffffffBaraye Inkar Bayad Ozve "..getElementData(source, "MafiaName").."("..getElementData(source, "MafiaID")..") #ffffffBashid!", player, 230,0,0 ,true) 
			exports["[4L]Notification"]:addNotification(player, "In Mashin Mafia Shoma Nist" , 'error')
		end		
	end
end)


addCommandHandler("makemveh",
function (thePlayer, cmd, MafiaID, Model, ...)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 11 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
if MafiaID == nil then exports["[4L]Notification"]:addNotification(thePlayer, "/makeveh [MafiaID] [Model] [MafiaName]" , 'error') return false end
if Model < "400" or Model == nil  then exports["[4L]Notification"]:addNotification(thePlayer, "Model Mashin Bayad Bishtar Az 400 Bashad!" , 'error') return false end
local MafiaName = table.concat ( { ... }, " " )
if MafiaName == nil then exports["[4L]Notification"]:addNotification(thePlayer, "/makeveh [MafiaID] [Model] [MafiaName]" , 'error') return false end
local x,y,z = getElementPosition(thePlayer)
local Plate = math.random(1,9999999)
local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `parkX` = ?, `parkY` = ?, `parkZ` = ?,`parkRotX` = ?, `parkRotY` = ?, `parkRotZ` = ?, `Plate` = ? ",MafiaID, Model, MafiaName, x, y, z,0,0,0, Plate )			
local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
setElementData( MafiaVehicle, "MafiaVeh", true)
setElementData( MafiaVehicle, "MafiaID", tonumber(MafiaID))
setElementData( MafiaVehicle, "MafiaName", MafiaName)
setElementData( MafiaVehicle, "Plate", Plate)
exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Shoma Yek Mashin Baraye Mafia ["..MafiaID.."] Create Kardid." , 'success')
dbFree(createSQL)
end)

addCommandHandler("delmveh",
function (thePlayer)
if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 13 then
		outputChatBox("#ff0000Shoma Dastresi Be In Dastoor Nadarid!", thePlayer, 255, 255, 255, true)
		return false
	end
local inCar = getPedOccupiedVehicle(thePlayer)
	if inCar then
	if not getElementData(inCar, "MafiaVeh") == true then exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) In Vehicle Motalegh Be Mafia Nist!" , 'error') return false end
		local Plate = getElementData(inCar, "Plate")
		local Query = dbQuery(accSys:getMySQLC(), "DELETE FROM MafiaVehicles WHERE Plate = '"..Plate.."';")
		dbFree(Query)
		destroyElement(inCar)
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Baraye Inkar Bayad Dakhel Mashin Bashid!" , 'error')
	end
end)

addCommandHandler("mpark",function (thePlayer)
	if accSys:GetPlayerData(thePlayer,"pLMafia") >= 1 or accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then
	if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
		outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
	else
	local inCar = getPedOccupiedVehicle(thePlayer)
	if inCar then
	if not getElementData(inCar, "MafiaVeh") == true then exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) In Vehicle Motalegh Be Mafia Nist!" , 'error') return false end
		local Plate = getElementData(inCar, "Plate")
		local x,y,z = getElementPosition(thePlayer)
		if z >= 950 then
			local rotX,rotY,rotZ = getElementRotation(thePlayer)
			setVehicleRespawnPosition (inCar,x,y,z,rotX,rotY,rotZ)
			local Query = dbQuery(accSys:getMySQLC(), "UPDATE `MafiaVehicles` SET `parkX` = '"..x.."', `parkY` = '"..y.."', `parkZ` = '"..z.."', `parkRotX` = '"..rotX.."', `parkRotY` = '"..rotY.."', `parkRotZ` = '"..rotZ.."' WHERE `Plate` = '"..Plate.."'")
			dbFree(Query)
			exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Location Park Change Shod!" , 'success')
		else
			exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Baraye Inkar Bayad Dakhel Garage Bashid!" , 'error')
		end
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Baraye Inkar Bayad Dakhel Mashin Bashid!" , 'error')
	end
	end
	else
		exports["[4L]Notification"]:addNotification(thePlayer, "(Garage) Shoma Leader/Co-Leader Mafia Nistid!" , 'error')
	end
end)


addCommandHandler("mrv",
function(thePlayer, cmd)
	if accSys:GetPlayerData(thePlayer,"pMafia") >= 1 and accSys:GetPlayerData(thePlayer,"pMafiaRank") >= 9 then 
		if getMafiaData(accSys:GetPlayerData(thePlayer,"pMafia"),"mTime") == 0 then
			outputChatBox("#ff0000(Error): Mafia Shoma Disable Ast!",thePlayer,255,255,255,true)
		else
			MyMafiaID = tonumber(accSys:GetPlayerData(thePlayer, "pMafia"))
			for index, MafiaMembers in ipairs(getElementsByType("player")) do 
				if getElementData(MafiaMembers, "loggedIn") == true then
					if tonumber(accSys:GetPlayerData(MafiaMembers, "pMafia")) == MyMafiaID then
						outputChatBox("#ff0000(Garage): #FFFFFFTamami Mashin Haye Mafia Tavasot #ff0000"..getPlayerName(thePlayer).." #ffffffRespawn Shodand!", MafiaMembers, 255, 255, 255, true)
					end
				end
			end
			for index, AllCars in ipairs(getElementsByType("vehicle")) do 
				if tonumber(getElementData(AllCars, "MafiaID")) == MyMafiaID then
					if isVehicleEmpty(AllCars) then
						respawnVehicle(AllCars)
					end
				end
			end
		end
	else
		outputChatBox ( "#ff0000(Garage): Shoma Co-Leader/Leader Mafiai Nistid!", thePlayer, 230,0,0 ,true) 
	end
end
)

addEvent("Remington",true)
addEventHandler("Remington",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mRemington") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(534,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Remington Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer Remington Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)

addEvent("GClass",true)
addEventHandler("GClass",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mGClass") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(400,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mGClass",(getMafiaData(IDMafia,"mGClass")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek G-Class Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mGClass",(getMafiaData(IDMafia,"mGClass")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mGClass",(getMafiaData(IDMafia,"mGClass")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mGClass",(getMafiaData(IDMafia,"mGClass")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer G-Class Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)

addEvent("Linerunner",true)
addEventHandler("Linerunner",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mLinerunner") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(403,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mLinerunner",(getMafiaData(IDMafia,"mLinerunner")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Linerunner Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mLinerunner",(getMafiaData(IDMafia,"mLinerunner")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mLinerunner",(getMafiaData(IDMafia,"mLinerunner")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mLinerunner",(getMafiaData(IDMafia,"mLinerunner")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer Linerunner Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)

addEvent("BenzSLR",true)
addEventHandler("BenzSLR",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mBenzSLR") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(502,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mBenzSLR",(getMafiaData(IDMafia,"mBenzSLR")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek BenzSLR Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mBenzSLR",(getMafiaData(IDMafia,"mBenzSLR")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mBenzSLR",(getMafiaData(IDMafia,"mBenzSLR")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mBenzSLR",(getMafiaData(IDMafia,"mBenzSLR")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer BenzSLR Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)

addEvent("Buggati",true)
addEventHandler("Buggati",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mBuggati") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(602,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mBuggati",(getMafiaData(IDMafia,"mBuggati")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Buggati Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mBuggati",(getMafiaData(IDMafia,"mBuggati")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mBuggati",(getMafiaData(IDMafia,"mBuggati")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
				local theVehicle = getPedOccupiedVehicle(thePlayer)
				if theVehicle == Veh then
					local Des = destroyElement(Veh)
					if (Des) then
						setMafiaData(IDMafia,"mBuggati",(getMafiaData(IDMafia,"mBuggati")+1))
						outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
					end
				end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer Buggati Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)

addEvent("Savanna",true)
addEventHandler("Savanna",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	local CheckQueryG = dbQuery(accSys:getMySQLC(), "SELECT * FROM houses;" )
	local result, numrows = dbPoll(CheckQueryG, 500)
	local id1 = getMafiaData(IDMafia,"mHQID")
	if id1 then
	for index, row in pairs(result) do
	id2 = row['ID']  
	if  tonumber(id1)==tonumber(id2) then  
	local xf,yf,zf = tonumber(row['X']), tonumber(row['Y']), tonumber(row['Z'])
	local x,y,zr = getElementPosition(thePlayer)
	local dis = getDistanceBetweenPoints3D(xf,yf,zf,x,y,zr)
	if dis < 20 then
	if getMafiaData(IDMafia,"mSavanna") >= 1 then
		local Xveh = getMafiaData(IDMafia,"mPutX")
		local Yveh = getMafiaData(IDMafia,"mPutY")
		local Zveh = getMafiaData(IDMafia,"mPutZ")
		local Veh = createVehicle(567,Xveh,Yveh+5,Zveh)
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		setVehicleColor(Veh,R,G,B,R,G,B)
		warpPedIntoVehicle(thePlayer,Veh)
		setMafiaData(IDMafia,"mSavanna",(getMafiaData(IDMafia,"mSavanna")-1))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Savanna Az Garage Bardashtid!",thePlayer,255,255,255,true)
		outputChatBox("#ff0000(Garage): #ffffffZaman Estefade Az In Mashin 30 Daghighe Mibashad!",thePlayer,255,255,255,true)
		local Marker = createMarker(Xveh,Yveh,Zveh,"cylinder",3,255,255,255,0)
		setTimer(function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mSavanna",(getMafiaData(IDMafia,"mSavanna")+1))
					outputChatBox("#ff0000(Garage): #ffffffZaman Mashin Garage Tamam Shod Va Mashin Pak Shod!",thePlayer,255,255,255,true)
				end
			end
		end,1800000,1)
		addEventHandler("onVehicleExplode",root,function()
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mSavanna",(getMafiaData(IDMafia,"mSavanna")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Terekid Va Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
		end)
		--[[addEventHandler("onMarkerHit",Marker,function()
			if player == thePlayer then
			local theVehicle = getPedOccupiedVehicle(thePlayer)
			if theVehicle == Veh then
				local Des = destroyElement(Veh)
				if (Des) then
					setMafiaData(IDMafia,"mSavanna",(getMafiaData(IDMafia,"mSavanna")+1))
					outputChatBox("#ff0000(Garage): #ffffffMashin Vared Garage Shod!",thePlayer,255,255,255,true)
				end
			end
			end
		end)]]
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf >= 1 then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
		addEventHandler("onVehicleStartEnter",getRootElement(),function(player,seat,jacked)
			local Maf = tonumber(accSys:GetPlayerData(player, "pMafia"))
			if Maf == IDMafia then
			else
				local theVehicle = getPedOccupiedVehicle (jacked)
				if theVehicle == Veh then
					if jacked then
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					else
						cancelEvent()
						outputChatBox ( "#ff0000(Garage): #ffffffShoma Nemitavanid Savar In Khodro Shavid!", player, 230,0,0 ,true) 
					end
				end
			end
		end)
		
	else
		outputChatBox("#ff0000(Garage): #ffffffDar Hale Hazer Savanna Dar Garage Nemibashad!",thePlayer,255,255,255,true)
	end
	else
		outputChatBox("#ff0000(Garage): #ffffffIn Garage Garage HQ Shoma Nemibashad.",thePlayer,255,255,255,true)
	end
	end
	end
	end	
	dbFree(CheckQueryG)
end)


addEvent("RemingtonShop",true)
addEventHandler("RemingtonShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mRemington") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pMoney") >= 500000 then
		setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")+1))
		local Model = 534
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		setVehicleColor( MafiaVehicle,R,G,B)
		dbFree(createSQL)
		takePlayerMoney(thePlayer,500000)
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Remington Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Pool Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)

--[[addEvent("RemingtonShop",true)
addEventHandler("RemingtonShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if accSys:GetPlayerData(thePlayer,"pMoney") >= 500000 then
		setMafiaData(IDMafia,"mRemington",(getMafiaData(IDMafia,"mRemington")+1))
		takePlayerMoney(thePlayer,500000)
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Remington Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Pool Kafi Nadarid!",thePlayer,255,255,255,true)
	end
end)]]

addEvent("GClassShop",true)
addEventHandler("GClassShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mGClass") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pGold") >= 5000 then
		setMafiaData(IDMafia,"mGClass",(getMafiaData(IDMafia,"mGClass")+1))
		local Model = 400
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		accSys:SetPlayerData(thePlayer,"pGold",(accSys:GetPlayerData(thePlayer,"pGold")-5000))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek G-Class Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Gold Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)

addEvent("LinerunnerShop",true)
addEventHandler("LinerunnerShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mLinerunner") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pGold") >= 500 then
		setMafiaData(IDMafia,"mLinerunner",(getMafiaData(IDMafia,"mLinerunner")+1))
		local Model = 403
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		setVehicleColor( MafiaVehicle,R,G,B)
		accSys:SetPlayerData(thePlayer,"pGold",(accSys:GetPlayerData(thePlayer,"pGold")-500))
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Linerunner Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Gold Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)

addEvent("BenzSLRShop",true)
addEventHandler("BenzSLRShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mBenzSLR") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pMoney") >= 20000000 then
		setMafiaData(IDMafia,"mBenzSLR",(getMafiaData(IDMafia,"mBenzSLR")+1))
		local Model = 502
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		setVehicleColor( MafiaVehicle,R,G,B)
		takePlayerMoney(thePlayer,20000000)
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Benz-SLR Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Pool Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)

addEvent("BuggatiShop",true)
addEventHandler("BuggatiShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mBuggati") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pMoney") >= 25000000 then
		setMafiaData(IDMafia,"mBuggati",(getMafiaData(IDMafia,"mBuggati")+1))
		local Model = 602
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		setVehicleColor( MafiaVehicle,R,G,B)
		takePlayerMoney(thePlayer,25000000)
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Buggati Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Pool Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)

addEvent("SavannaShop",true)
addEventHandler("SavannaShop",root,function(thePlayer)
	local IDMafia = accSys:GetPlayerData(thePlayer,"pMafia")
	if getMafiaData(IDMafia,"mSavanna") >= 2 then
		outputChatBox("#ff0000(Garage): #ffffffShoma Nemitavanid Bishtar Az #ff00002 #ffffffMashin Az In Model Baraye Mafia Bekharid!",thePlayer,255,255,255,true)
	else
	if accSys:GetPlayerData(thePlayer,"pMoney") >= 750000 then
	setMafiaData(IDMafia,"mSavanna",(getMafiaData(IDMafia,"mSavanna")+1))
		local Model = 567
		local R = getMafiaData(IDMafia,"mR")
		local G = getMafiaData(IDMafia,"mG")
		local B = getMafiaData(IDMafia,"mB")
		local MafiaName = getMafiaData(IDMafia,"mName")
		local x = getMafiaData(IDMafia,"mGarageX")
		local y = getMafiaData(IDMafia,"mGarageY")
		local z = getMafiaData(IDMafia,"mGarageZ")
		local Plate = math.random(1,9999999)
		local createSQL = dbQuery(accSys:getMySQLC(), "INSERT INTO `MafiaVehicles` SET `MafiaID` = ?, `Model` = ?, `MafiaName` = ?, `ParkX` = ?, `ParkY` = ?, `ParkZ` = ?,`ParkRotX` = ?, `ParkRotY` = ?, `ParkRotZ` = ?, `Plate` = ?, `R` = ?, `G` = ?, `B` = ? ",IDMafia,Model,MafiaName,x,y,z,0,0,0,Plate,R,G,B)			
		local MafiaVehicle = createVehicle ( tonumber(Model), tonumber(x+1), tonumber(y+1), tonumber(z))
		setElementData( MafiaVehicle, "MafiaVeh", true)
		setElementData( MafiaVehicle, "MafiaID", tonumber(IDMafia))
		setElementData( MafiaVehicle, "MafiaName", MafiaName)
		setElementData( MafiaVehicle, "Plate", Plate)
		setVehicleColor( MafiaVehicle,R,G,B)
		takePlayerMoney(thePlayer,750000)
		outputChatBox("#ff0000(Garage): #ffffffShoma Yek Savanna Baraye Mafia Kharidari Kardid.",thePlayer,255,255,255,true)
	else
		outputChatBox("#ff0000(Garage): #ffffffShoma Pool Kafi Nadarid!",thePlayer,255,255,255,true)
	end
	end
end)


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------

addCommandHandler("mafiahelp", function(thePlayer)
	outputChatBox("#ff0000________________________________________________________________",thePlayer,255,255,255,true)
	outputChatBox("#ff0000\n(Mafia-System): #ffffffBaraye Sakht Mafia Az CMD #FF0000/createmafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Fix Kardan Rank Haye Mafia Az CMD #FF0000/fixmafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Didan Panel Mafia Az CMD #FF0000/mymafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Tanzime Rang Mafia Az CMD #FF0000/setmcolor #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Didan Moshakhasat Mafia Az CMD #FF0000/mafiacard (ID Mafia) #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Invite Dadan Player Be Mafia Az CMD #FF0000/minv #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Delete Mafia Az CMD #FF0000/deletemafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Leave Az Mafia Az CMD #FF0000/mleave #ffffffEstefade Konid",thePlayer,255,255,255,true)
	--outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Kick Az Mafia Az CMD #FF0000/mkick #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Set Kardan Rank Player Dar Mafia Az CMD #FF0000/setmrank #ffffffEstefade Konid",thePlayer,255,255,255,true)
	--outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Set Kardan Skin Mafia Az CMD #FF0000/setmskin #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Set Kardan Garage Mafia Az CMD #FF0000/setgarage #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Set Kardan Skin Mafia Baraye Player Az CMD #FF0000/setskinmafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	--outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Pardakht Kardan Mat HQ Dar Mafia Az CMD #FF0000/pardakhtmat #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Set Kardan Spawn Khod Be Mafia Az CMD #FF0000/setspawnmafia #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Mafia-System): #ffffffBaraye Didan List Mafia Ha Az CMD #FF0000/mafias #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Garage-System): #ffffffBaraye Park Kardan Mashin Mafia Az CMD #FF0000/mpark #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000(Garage-System): #ffffffBaraye Respawn Kardan Mashin Mafia Ha Mafia Az CMD #FF0000/mrv #ffffffEstefade Konid",thePlayer,255,255,255,true)
	outputChatBox("#ff0000\n________________________________________________________________",thePlayer,255,255,255,true)
end)

------------------------------------------------------
---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------