local accSys = exports["[4L]Accounts"]
local miscSys = exports["[4L]Core"]

addCommandHandler("report",function(thePlayer)
	--if tonumber(accSys:GetPlayerData(thePlayer,"pAdmin")) <= 0 then
	if getElementData(thePlayer, "needReport") ~= true then
		triggerClientEvent(thePlayer,"BiadPanelReport",thePlayer)
	else
		outputChatBox("#339DFFSabr Konid Ta Report Ghabli Pasokh Dade Shavad!", thePlayer, 255, 255, 255, true)
	end
	--else
		--outputChatBox("#ff0000 Error: Shoma Admin Hastid Va Nemitavanid Report Dahid!", thePlayer, 255, 255, 255, true)
	--end
end)

addEvent("ReportErsalKon",true)
addEventHandler("ReportErsalKon",getRootElement(),function(client,MatnReport)
		local message = MatnReport
		--outputChatBox("#33FFE5Server: Darkhaste Komak'e Shoma Baraye Ma Ersal Shod.", thePlayer, 255, 255, 255, true)
		for index, sendToAdmin in ipairs( getElementsByType("player") ) do 
			if getElementData(sendToAdmin, "loggedIn") == true then
				if tonumber(accSys:GetPlayerData(sendToAdmin, "pAdmin")) > 0 then
					if #message > 0 then
						outputChatBox("#339DFF(Report-System): #ffffffPlayer #339DFF"..getPlayerName(client).." ("..getElementData(client, "ID")..") #ffffff Ba Reason: #FF0068"..message.." #ffffffReport Dade Ast!", sendToAdmin, 255, 255, 255, true)
						setElementData(client, "needReport", true, false)
					end
				end
			end
		end
end)


addCommandHandler("al",
function (thePlayer, command, ...)
	if getElementData(thePlayer, "loggedIn") == true then
	if (...) then
		local message = table.concat({ ... }, " ")
		local onReporting = getElementData(thePlayer, "onReporting")
		if getElementData(thePlayer, "onReporting") ~= nil then
			for index, talkToAdmin in ipairs( getElementsByType("player") ) do 
				if tostring(onReporting) == getPlayerName(talkToAdmin) then
					if talkToAdmin then
							if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) > 0 then
							outputChatBox("#339DFF[Admin "..getPlayerName(thePlayer).."]: #ffffff"..message, talkToAdmin, 255, 255, 255, true)
							outputChatBox("#339DFF[Admin "..getPlayerName(thePlayer).."]: #ffffff"..message, thePlayer, 255, 255, 255, true)
						else
							outputChatBox("#339DFF[Player "..getPlayerName(thePlayer).."]: #ffffff"..message, talkToAdmin, 255, 255, 255, true)
							outputChatBox("#339DFF[Player "..getPlayerName(thePlayer).."]: #ffffff"..message, thePlayer, 255, 255, 255, true)
						end
					end
				end
			end
		else
			outputChatBox("#339DFF[Error]: #ffffffShoma Dar Hal Report Nistid!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#C0C0C0Bezan: /al <Message>", thePlayer, 255, 255, 255, true)
	end
	end
end)

addCommandHandler("reports",
function (thePlayer, command)
if getElementData(thePlayer, "loggedIn") == true then
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) > 0 then
		for index, needReports in ipairs( getElementsByType("player") ) do 
			if getElementData(needReports, "needReport") == true then
				outputChatBox("#339DFF(Report-System): #ffffffPlayer #339DFF"..getPlayerName(needReports).." ("..getElementData(needReports, "ID")..") #ffffffReport Dade Ast!", thePlayer, 255, 255, 255, true)
			end
		end
	else
		outputChatBox("#ff0000Baraye Inkar Bayad Admin Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
end)

addCommandHandler("openreport",
function (thePlayer, command, player)
if getElementData(thePlayer, "loggedIn") == true then
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) > 0 then
		local find = miscSys:findPlayer(thePlayer,player)
		if find then
			if getElementData(find, "needReport") == true then
				setElementData(find, "needReport", nil, false)
				local myName = getPlayerName(thePlayer)
				local yourName = getPlayerName(find)
				setElementData(find, "onReporting", tostring(myName), false)
				setElementData(thePlayer, "onReporting", tostring(yourName), false)
				outputChatBox("#4F0584(Report-System): #ffffffShoma Report'e Player "..yourName.." Ra Baz Kardid!", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ff00Admin "..myName.." Report'e Shoma Ra Baz Kard!", find, 255, 255, 255, true)
				outputChatBox("#4F0584Baraye Sohbat Ba Admin (Bezan: /al <Message>)", find, 255, 255, 255, true)
				for index, sendToAdmins in ipairs( getElementsByType("player") ) do 
					if getElementData(sendToAdmins, "loggedIn") == true then
						if sendToAdmins ~= thePlayer then
	                     if tonumber(accSys:GetPlayerData(sendToAdmins, "pAdmin")) > 0 then
								outputChatBox("#00ff00[Admin-Warn]: #ffffffAdmin #ff4300"..myName.." #ffffffReport'e Player #ff4300"..yourName.." #ffffffRa Baz Kard!", sendToAdmins, 255, 255, 255, true)
							end
						end
					end
				end
			else
				outputChatBox("#339DFF[Error]: #ffffffIn Player Darkhaste Komaki Nadarad!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#339DFF[Error]: #ffffffPlayer Peyda Nashod!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#339DFFBaraye Inkar Bayad Admin Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
end)

addCommandHandler("closereport",
function (thePlayer, command, player)
if getElementData(thePlayer, "loggedIn") == true then
	if tonumber(accSys:GetPlayerData(thePlayer, "pAdmin")) > 0 then
		local find = miscSys:findPlayer(thePlayer,player)
		if find then
			if getElementData(find, "needReport") == true then
				setElementData(find, "needReport", nil, false)
				local myName = getPlayerName(thePlayer)
				local yourName = getPlayerName(find)
				outputChatBox("#339DFF(Report-System): #ffffffShoma Report'e Player "..yourName.." Ra Bastid!", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ff00Admin "..myName.." Report'e Shoma Ra Bast!", find, 255, 255, 255, true)
				for index, sendToAdmins in ipairs( getElementsByType("player") ) do 
					if getElementData(sendToAdmins, "loggedIn") == true then
						if sendToAdmins ~= thePlayer then
							if tonumber(accSys:GetPlayerData(sendToAdmins, "pAdmin")) > 0 then
								outputChatBox("#4F0584[Admin-Warn]: #ffffffAdmin #4F0584"..myName.." #ffffffReport'e Player #4F0584"..yourName.." #ffffffRa Bast!", sendToAdmins, 255, 255, 255, true)
							end
						end
					end
				end
			elseif getElementData(find, "onReporting") ~= nil then
				setElementData(find, "onReporting", nil, false)
				setElementData(thePlayer, "onReporting", nil, false)
				local myName = getPlayerName(thePlayer)
				local yourName = getPlayerName(find)
				outputChatBox("#339DFF(Report-System): #ffffffShoma Darkhaste Komak'e Player "..yourName.." Ra Bastid!", thePlayer, 255, 255, 255, true)
				outputChatBox("#00ff00Admin "..myName.." Report'e Shoma Ra Bast!", find, 255, 255, 255, true)
				for index, sendToAdmins in ipairs( getElementsByType("player") ) do 
					if getElementData(sendToAdmins, "loggedIn") == true then
						if sendToAdmins ~= thePlayer then
							if tonumber(accSys:GetPlayerData(sendToAdmins, "pAdmin")) > 0 then
								outputChatBox("#339DFF[Admin-Warn]: #ffffffAdmin #4F0584"..myName.." #ffffffReport'e Player #4F0584"..yourName.." #ffffffRa Bast!", sendToAdmins, 255, 255, 255, true)
							end
						end
					end
				end
			else
				outputChatBox("#339DFF[Error]: #ffffffIn Player Darkhaste Komaki Nadarad!", thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox("#339DFF[Error]: #ffffffPlayer Peyda Nashod!", thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox("#339DFFBaraye Inkar Bayad Admin Bashid!", thePlayer, 255, 255, 255, true)
	end
	end
end)
