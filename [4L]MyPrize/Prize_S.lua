local accSys = exports["[4L]Accounts"]

addEvent("Collect",true)
addEventHandler("Collect",getRootElement(),function(thePlayer)
	if accSys:GetPlayerData(thePlayer,"pMyPrize") >= 1 then
		outputChatBox("#ff0000(Error): #ffffffShoma 1 Bar Prize Daryaft Kardid!",thePlayer,255,255,255,true)
	else
		if accSys:GetPlayerData(thePlayer,"pLevel") >= 3 then
			outputChatBox("#ff0000(Error): #ffffffLevel Shoma Bishtar Az 2 Ast!",thePlayer,255,255,255,true)
		else
			local Money = math.random(1000000,3000000)
			givePlayerMoney(thePlayer,Money)
			local Gold = math.random(50,250)
			accSys:SetPlayerData(thePlayer,"pGold",tonumber(accSys:GetPlayerData(thePlayer,"pGold"))+Gold)
			local Level = 2
			accSys:SetPlayerData(thePlayer,"pLevel",Level)
			setElementData(thePlayer,"levelPlayer",Level)
			outputChatBox("#00ff00(MyPrize): #ffffffShoma #00ff00"..Money.."$ #ffffffVa #ffff00"..Gold.." Gold #ffffffDaryaft Kardid",thePlayer,255,255,255,true)
			outputChatBox("#00ff00(MyPrize): #ffffffLevel Shoma Be #00ff00"..Level.." #ffffffSet Shod",thePlayer,255,255,255,true)
			accSys:SetPlayerData(thePlayer,"pMyPrize",1)
		end
	end
end)

addCommandHandler("myprize",function(thePlayer)
	triggerClientEvent("BiadPanelPrize",thePlayer,thePlayer)
	triggerClientEvent("CheckKonPrize",thePlayer,thePlayer,tonumber(accSys:GetPlayerData(thePlayer,"pMyPrize")))
end)