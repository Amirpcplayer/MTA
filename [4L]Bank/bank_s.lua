---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------
local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

ATM = {}
ATM[1] = createObject(2942,2010.8,-1451.3,13.2,0,0,0)
ATM[2] = createObject(2942,1205.7,-1430.5,13,0,0,270)
ATM[3] = createObject(2942,1919.6,-1786.8,13.2,0,0,0)
ATM[4] = createObject(2942,2865.7,-1418.1,10.6,0,0,90)
ATM[5] = createObject(2942,555.3,-1439.2,15.3,0,0,272)
ATM[6] = createObject(2942,2173.9,1409.4,10.7,0,0,270)
ATM[7] = createObject(2942,-2756.7,-220,6.8,0,0,180)
ATM[8] = createObject(2942,-1967.2,265.39999,34.9,0,0,270)

Blip = {}
for i = 1,#ATM do
    Blip[i] = createBlipAttachedTo(ATM[i],31,2,255,0,0,255,0,99999.0,root)
	setBlipVisibleDistance(Blip[i],200)
end

MojoodiBank = {}

addEventHandler("onPlayerLoggedIn",getRootElement(),function()
    if MojoodiBank[source] == 0 or MojoodiBank[source] == nil then
		MojoodiBankesh = accSys:GetPlayerData(source,"pBank")
		MojoodiBank[source] = MojoodiBankesh
		print("Pool Bank "..getPlayerName(source).." Behine Shod")
	end
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
    MojoodiBankesh = MojoodiBank[source]
    accSys:SetPlayerData(source,"pBank",MojoodiBankesh)
    print("Pool Bank "..getPlayerName(source).." Set Shod")
end)

BankTimer = {}
addEventHandler("onElementClicked",getRootElement(),function(button,state,player)
	if BankTimer[player] then
		return false
	end
	BankTimer[player] = setTimer(function(player)
		BankTimer[player] = nil
	end,2000,1,player)
	for i = 1,#ATM do
		if source == ATM[i] then
			x,y,z = getElementPosition(player)
			xa,ya,za = getElementPosition(ATM[i])
			dis = getDistanceBetweenPoints3D(x,y,z,xa,ya,za)
			if dis <= 5 then
				if not isPedInVehicle(player) then
					triggerClientEvent("PanelBank",player,player)
					Mojoodi = tonumber(MojoodiBank[player])
					triggerClientEvent("MojoodiBede",player,player,Mojoodi)
				end
			end
		end
    end
end)

addEvent("VarizKon",true)
addEventHandler("VarizKon",getRootElement(),function(client,Mablagh)
    if getPlayerMoney(source) >= Mablagh then
        takePlayerMoney(source,Mablagh)
        MojoodiBank[source] = MojoodiBank[source] + Mablagh
        outputChatBox("#00ff00(Bank): #ffffffShoma Mablagh #00ff00"..Mablagh.." #ffffffBe Hesab Khod Variz Kardid",source,255,255,255,true)
        triggerClientEvent("MojoodiBede",source,source,tonumber(MojoodiBank[source]))
    else
        outputChatBox("#ff0000(Error): Shoma In Meghdar Pool Dar Dast Khod Nadarid!",source,255,255,255,true)
    end
end)

addEvent("BardashtKon",true)
addEventHandler("BardashtKon",getRootElement(),function(client,Mablagh)
    if MojoodiBank[source] >= Mablagh then
        MojoodiBank[source] = MojoodiBank[source] - Mablagh
        givePlayerMoney(source,Mablagh)
        outputChatBox("#00ff00(Bank): #ffffffShoma Mablagh #00ff00"..Mablagh.." #ffffffAz Hesab Khod Bardasht Kardid",source,255,255,255,true)
        triggerClientEvent("MojoodiBede",source,source,tonumber(MojoodiBank[source]))
    else
        outputChatBox("#ff0000(Error): Shoma In Meghdar Pool Dar Hesab Khod Nadarid!",source,255,255,255,true)
    end
end)

addEvent("EnteghalBede",true)
addEventHandler("EnteghalBede",getRootElement(),function(client,Mablagh,Name)
    if MojoodiBank[source] >= Mablagh then
        Taraf = getPlayerFromName(Name)
        if getElementData(Taraf,"loggedIn") == true then
            MojoodiBank[source] = MojoodiBank[source] - Mablagh
            MojoodiBank[Taraf] = MojoodiBank[Taraf] + Mablagh
            outputChatBox("#00ff00(Bank): #ffffffShoma Mablagh #00ff00"..Mablagh.." #ffffffBe Hesab #cccccc"..Name.." #ffffffVariz Kardid",source,255,255,255,true)
            outputChatBox("#00ff00(Bank): #cccccc"..getPlayerName(source).." #ffffffMablagh #00ff00"..Mablagh.." #ffffffBe Hesab Shoma Variz Kard",source,255,255,255,true)
            triggerClientEvent("MojoodiBede",source,source,tonumber(MojoodiBank[source]))
        else
            outputChatBox("#ff0000(Error): In Player Dar Server Vojood Nadarad",source,255,255,255,true)
        end
    else
        outputChatBox("#ff0000(Error): Shoma In Meghdar Pool Dar Hesab Khod Nadarid!",source,255,255,255,true)
    end
end)

------------------------------------------------------
---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------