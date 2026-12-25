function convertNumber( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1,%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end
local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]
fasele = 6
addCommandHandler("pay",
function(thePlayer, cmd, player, amount)
	local find = miscSys:findPlayer ( thePlayer,player )
	local amount = tonumber(amount)
	local level = accSys:GetPlayerData(thePlayer, "pLevel")
	if player then
	if find then
	if thePlayer ~= find then
		local Mahdodiatesh = tonumber(accSys:GetPlayerData(thePlayer, "pEnteghal"))
		if Mahdodiatesh >= amount then
			local x,y,z = getElementPosition(thePlayer)
			local mx,my,mz = getElementPosition(find)
			local de = getDistanceBetweenPoints3D(x,y,z,mx,my,mz)
			if de < fasele then
				local targetPlayer = getPlayerName ( find )
				local money = getPlayerMoney(thePlayer)
				local findMoney = getPlayerMoney(find)
				local radius = createColSphere(x, y, z, 10)--near
				local nearPlayers = getElementsWithinColShape(radius, "player")--near
				if tonumber(level) > 3 then
				if tonumber(amount) > 999 then
					if tonumber(amount) <= tonumber(money) then
						if tonumber(level) < 3 then
							if tonumber(amount) <= 25000 then
								givePlayerMoney(find, amount)
								takePlayerMoney(thePlayer, amount)
								local Mahdodiatesh2 = tonumber(accSys:GetPlayerData(thePlayer, "pEnteghal"))
								local KamShe = Mahdodiatesh2 - tonumber(amount)
								accSys:SetPlayerData(thePlayer, "pEnteghal",tonumber(KamShe))
								for _, player in ipairs(nearPlayers) do
									outputChatBox("#cccccc(( "..getPlayerName(thePlayer).." #ffffffAz Jibesh #00ff00"..convertNumber(amount).."$ #ffffffDarAvord o Be "..targetPlayer.." #ffffffDad #cccccc))", player, 255, 255, 255, true)
								end 
								--exports.Logs:newLog("Pay","Player "..getPlayerName(thePlayer).." Be Player "..targetPlayer.." Meghdare $"..convertNumber(amount).." Dad!")
								outputDebugString("Player "..getPlayerName(thePlayer).." Be Player "..targetPlayer.." Meghdare $"..convertNumber(amount).." Pay Kard!")
								outputChatBox("#00ff00-$"..convertNumber(amount).." #ffffff| Pardakht Be: #cccccc"..targetPlayer, thePlayer, 255, 255, 255, true)
								outputChatBox("#00ff00+$"..convertNumber(amount).." #ffffff| Daryafti Az: #cccccc"..getPlayerName(thePlayer), find, 255, 255, 255, true)
								local MojazEmroz = tonumber(accSys:GetPlayerData(thePlayer, "pEnteghal"))
								outputChatBox("#c2b636Hade Mojaze Ja Be Jai Emroze Pool Shoma: $"..MojazEmroz.."", thePlayer, 255, 255, 255, true)
							else
								outputChatBox("#ff0000✖️ #ffffffShoma Ta $25,000 Mitonid Pool Pay Konid!", thePlayer, 255, 255, 255, true)
							end
						elseif tonumber(level) > 3 then
							if tonumber(amount) <= 10000000 then
								givePlayerMoney(find, amount)
								takePlayerMoney(thePlayer, amount)
								local Mahdodiatesh2 = tonumber(accSys:GetPlayerData(thePlayer, "pEnteghal"))
								local KamShe = Mahdodiatesh2 - tonumber(amount)
								accSys:SetPlayerData(thePlayer, "pEnteghal",tonumber(KamShe))
								for _, player in ipairs(nearPlayers) do
									outputChatBox("#cccccc(( "..getPlayerName(thePlayer).." #ffffffAz Jibesh #00ff00"..convertNumber(amount).."$ #ffffffDarAvord o Be "..targetPlayer.." #ffffffDad #cccccc))", player, 255, 255, 255, true)
								end 
								--exports.Logs:newLog("Pay","Player "..getPlayerName(thePlayer).." Be Player "..targetPlayer.." Meghdare $"..convertNumber(amount).." Dad!")
								outputDebugString("Player "..getPlayerName(thePlayer).." Be Player "..targetPlayer.." Meghdare $"..convertNumber(amount).." Pay Kard!")
								outputChatBox("#00ff00-$"..convertNumber(amount).." #ffffff| Pardakht Be: #cccccc"..targetPlayer, thePlayer, 255, 255, 255, true)
								outputChatBox("#00ff00+$"..convertNumber(amount).." #ffffff| Daryafti Az: #cccccc"..getPlayerName(thePlayer), find, 255, 255, 255, true)
								local MojazEmroz = tonumber(accSys:GetPlayerData(thePlayer, "pEnteghal"))
								outputChatBox("#c2b636Hade Mojaze Ja Be Jai Emroze Pool Shoma: $"..MojazEmroz.."", thePlayer, 255, 255, 255, true)
							else
								outputChatBox("#ff0000✖️ #ffffffShoma Ta $10,000,000 Mitonid Pool Pay Konid!", thePlayer, 255, 255, 255, true)
							end
						end
					else
						outputChatBox("#ff0000✖️ #ffffffShoma Dar Jib Khod $"..amount.." Nadarid!", thePlayer, 255, 255, 255, true)
					end
					else
						outputChatBox("#ff0000✖️ #ffffffMablagh Bayad Balaye $1,000 Bashad!", thePlayer, 255, 255, 255, true)
					end
					else
						outputChatBox("#ff0000✖️ #ffffffBaraye Inkar Bayad Level +3 Dashte Bashid!", thePlayer, 255, 255, 255, true)
					end
			else
				outputChatBox("#ff0000✖️ #ffffffBaraye Inkar Bayad Nazdik Player Bashid!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#ff0000✖️ #ffffffJa Be Jai Rozane Bish Az $300,000 Pol Mojaz Nist!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#ff0000✖️ #ffffffBe Khodet Nemitoni Pool Pay Koni!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000✖️ #ffffffPlayer Peyda Nashod!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#C0C0C0Bezan: /pay <PartOfName/ID> <Meghdar>", thePlayer, 255, 255, 255, true)
	end
end
)