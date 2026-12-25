
vehicles = {}

function loadvehicle(thePlayer)
    local CheckQuery = dbQuery(accSys:getMySQLC(), "SELECT * FROM vehicles WHERE `vOwner` = ?;",tonumber(playerID[thePlayer]) )
	local result, numrows = dbPoll(CheckQuery, -1)
	if (result and numrows > 0) then
		for index, row in pairs(result) do
			vehicles[tonumber(playerID[thePlayer])] = {}
			vehicles[tonumber(playerID[thePlayer])][tonumber(row["vID"])] = createVehicle(411,0,0,0)
		end
	end
	dbFree(CheckQuery)
end

addCommandHandler("carinfo",function(thePlayer)
	local id = tonumber(playerID[thePlayer])
	for index,allcars in ipairs(vehicles[id]) do
		outputChatBox(""..index.." - "..getElementModel(.."",thePlayer)
	end
end)