local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]



--------------------------------------------------------------------------------------------------------=[ Local Functions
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
--------------------------------------------------------------------------------------------------------=[ Gold System Functions
function givePlayerGold(player,amount)
	if not (isElement(player) and getElementType(player) == "player") then return false end
	local oldPlayerGoldAmount = getPlayerGold(player)
	local newPlayerGoldAmount = oldPlayerGoldAmount + tonumber(amount)
	accSys:SetPlayerData(player, "pGold", newPlayerGoldAmount)
end
function takePlayerGold(player,amount)
	if not (isElement(player) and getElementType(player) == "player") then return false end
	local oldPlayerGoldAmount = getPlayerGold(player)
	local newPlayerGoldAmount = oldPlayerGoldAmount - tonumber(amount)
	accSys:SetPlayerData(player, "pGold", newPlayerGoldAmount)
end
function getPlayerGold(player)
	if not (isElement(player) and getElementType(player) == "player") then return false end
	local pGold = tonumber(accSys:GetPlayerData(player, "pGold"))
	return pGold
end
--------------------------------------------------------------------------------------------------------=[ Commands
function givePlayerGoldAmount(thePlayer,command,target,amount)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 10 then
		outputChatBox("#33AA33Error: Motasefane dastresi be in dastoor baraye shoma maghdoor nist.", thePlayer, 255, 255, 255, true)
		return false
	end
	if ( target == nil) or (amount == nil) then
		outputChatBox("#ff0000Bezan: /"..command.." <PartOfName/ID> <amount>", thePlayer, 0, 255, 0,true)
	else
			local find = miscSys:findPlayer(thePlayer,target)
		if find then
			local targetPlayer = getPlayerName ( find )
			givePlayerGold(find,tonumber(amount))
			outputChatBox("#ffc800(Gold-System): #ffffffShoma Be #ffc800"..targetPlayer.."#ffffff Meghdar #ffc800("..convertNumber(tonumber(amount)).." )#ffffff Gold Dadid!", thePlayer, 0, 255, 0,true)
			outputChatBox("#ffc800(Gold-System): #ffffffAdmin #ffc800"..getPlayerName(thePlayer).." #ffffffBe Shoma Meghdar #ffc800("..convertNumber(tonumber(amount)).." )#ffffff Gold Dad!", find, 0, 255, 0, true)
		else
			outputChatBox("#ff0000[Error]: #ffffffChenin Playeri Peyda Nashod!", thePlayer, 0, 255, 0,true)
		end
	end
end
addCommandHandler("givegold", givePlayerGoldAmount)
function takePlayerGoldAmount(thePlayer,command,target,amount)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 10 then
		outputChatBox("#33AA33Error: Motasefane dastresi be in dastoor baraye shoma maghdoor nist.", thePlayer, 255, 255, 255, true)
		return false
	end
	if ( target == nil) or (amount == nil) then
		outputChatBox("#ff0000Bezan: /"..command.." <PartOfName/ID> <amount>", thePlayer, 0, 255, 0,true)
	else
			local find = miscSys:findPlayer(thePlayer,target)
		if find then
			local targetPlayer = getPlayerName ( find )
			takePlayerGold(find,tonumber(amount))
			outputChatBox("#ffc800(Gold-System): #ffffffShoma Az #ffc800"..targetPlayer.."#ffffff Meghdar #ffc800("..convertNumber(tonumber(amount)).." )#ffffff Gold Kasr Kardid!", thePlayer, 0, 255, 0,true)
			outputChatBox("#ffc800(Gold-System): #ffffffPlayer #ffc800"..targetPlayer.."#ffffff Dar Hal Hazer Meghdar #ffc800("..convertNumber(getPlayerGold(find)).." )#ffffff Gold Darad!", thePlayer, 0, 255, 0,true)
			outputChatBox("#ffc800(Gold-System): #ffffffAdmin #ffc800"..getPlayerName(thePlayer).." #ffffffAz Shoma Meghdar #ffc800("..convertNumber(tonumber(amount)).." )#ffffff Gold Kasr Kard!", find, 0, 255, 0, true)
		else
			outputChatBox("#ff0000[Error]: #ffffffChenin Playeri Peyda Nashod!", thePlayer, 0, 255, 0,true)
		end
	end
end
addCommandHandler("takegold", takePlayerGoldAmount)
function showPlayerGolds(thePlayer,command,target)
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) < 7 then
		outputChatBox("#33AA33Error: Motasefane dastresi be in dastoor baraye shoma maghdoor nist.", thePlayer, 255, 255, 255, true)
		return false
	end
	if ( taraf == nil) then
		outputChatBox("#ff0000Bezan: /"..command.." <PartOfName/ID>", thePlayer, 0, 255, 0,true)
	else
			local find = miscSys:findPlayer(thePlayer,target)
		if find then
			local targetPlayer = getPlayerName ( find )
			outputChatBox("#ffc800(Gold-System): #ffffffPlayer #ffc800"..targetPlayer.."#ffffff Meghdar #ffc800("..convertNumber(getPlayerGold(find)).." g)#ffffff Gold Darad!", thePlayer, 0, 255, 0,true)
		else
			outputChatBox("#ff0000[Error]: #ffffffChenin Playeri Peyda Nashod!", thePlayer, 0, 255, 0,true)
		end
	end
end
addCommandHandler("showgold", showPlayerGolds)
