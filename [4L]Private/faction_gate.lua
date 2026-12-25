local accSys = exports["[4L]Accounts"]
local adminSys = exports["[4L]Staff"]
local JobObjects = {
	-- { Object-ID , X , Y , Z , Breakable , Whitelist },
	{980,939.20001220703,-1027.8000488281,33.700000762939,0,5.5,20.00,2},
	
	{980,1706,1607.7,11.8,74,0,5.5,20.00,3},
	--{980,1026.9,-369.60001,75.2,0,5.4,10.00,7},
	{968,1544.6999511719, -1630.8000488281, 13.199999809265,90,5.5,20.00,1},
	--{980,939.20001220703,-1027.8000488281,33.700000762939,0,5.5,20.00,2},
	
	
	{980,-489.376953125,-562.3798828125,27.234375,180,5.5,20.00,3},--NG
	{980,3377.7890625,-19.067378997803,22.045311737061,90,5.5,20.00,3},--NG
	--{980,1759.1435546875,-1698.7144775391,13.555365562439,180,5.5,10.00,9},--Mechanic
	
	
	{971,777.79998779297,-1330.3000488281,12.9,0,8.5,13.00,7}, -- NR
	{971,777.59997558594,-1384.9000244141,13.10000038147,0,8.5,13.00,7}, -- NR
	
	{980,1590.3000488281,-1637.9000244141,15,0,5.5,15.00,1}, -- PD Garage
	
	-- FBI Gates  -- Thunderking Editaion
	{971,310.7255859375,-1556.443359375,31,120,5.5,15,2},
	{971,364.9814453125,-1468.3837890625,31,30,5.5,15.00,2},
	{980,1212.8,-1052,33.7,1.74,5.5,15.00,6}, -- School
	
    
}


Gate = {}
Marker = {}
GateStats = {} -- Close:0 , Open:1 , InMove:2
markID = {}
GateTimer = {}
ZMove = {}
MarkSize = {}

function CreateGatesForJobs()
	for i=1,#JobObjects do
		Gate[i] = createObject(JobObjects[i][1],JobObjects[i][2],JobObjects[i][3],JobObjects[i][4])
		Marker[i] = createMarker(JobObjects[i][2],JobObjects[i][3],JobObjects[i][4],"cylinder",JobObjects[i][7],255,255,255,0)
		setElementRotation(Gate[i],0,0,JobObjects[i][5])
		if i == 3 then
			setElementRotation(Gate[i],0,90,JobObjects[i][5])
		end
		GateStats[i] = 0
		setElementDoubleSided(Gate[i],true)
		ZMove[i] = JobObjects[i][6]
		MarkSize[i] = JobObjects[i][7]
		markID[Marker[i]] = i
		
		if i == 3 then
			addEventHandler("onMarkerHit",Marker[i],function(hitElement)
			if isElement(hitElement) and getElementType(hitElement) == "player" then
				if getElementInterior(hitElement) == 0 and getElementDimension(hitElement) == 0 then
					local NowID = markID[source]
					if accSys:GetPlayerData(hitElement,"pFaction") == 1 or accSys:GetPlayerData(hitElement,"pFaction") == 2 or accSys:GetPlayerData(hitElement,"pFaction") == 3 or accSys:GetPlayerData(hitElement,"pFaction") == 8 or accSys:GetPlayerData(hitElement,"pFaction") == JobObjects[NowID][8] then
					if GateStats[NowID] == 0 then
						local X,Y,Z = getElementPosition(source)
						local xx,yy,zz = getElementRotation(Gate[NowID])
						moveObject(Gate[NowID],1500,X,Y,Z,0,-90,0,"InOutQuad") -- InOutQuad
						GateStats[NowID] = 2
						GateTimer[NowID] = setTimer(function(NowID)
							GateStats[NowID] = 1
							GateTimer[NowID] = nil
							local X,Y,Z = getElementPosition(Gate[NowID])
							local chatSphere = createColSphere( X,Y,Z, MarkSize[NowID] )
							local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
							destroyElement( chatSphere )
							if #nearbyPlayers <= 0 then
								if GateStats[NowID] == 1 then
									local xx,yy,zz = getElementRotation(Gate[NowID])
									moveObject(Gate[NowID],1500,X,Y,Z,0,90,0,"InOutQuad")
									GateStats[NowID] = 2
									GateTimer[NowID] = setTimer(function(NowID)
										GateStats[NowID] = 0
										GateTimer[NowID] = nil
									end,1500,1,NowID)
								end
							end
						end,1500,1,NowID)
					end
					end
				end
			end
		end)
		
		addEventHandler("onMarkerLeave",Marker[i],function(hitElement)
			if isElement(hitElement) and getElementType(hitElement) == "player" then
				if getElementInterior(hitElement) == 0 and getElementDimension(hitElement) == 0 then
					local NowID = markID[source]
					if GateStats[NowID] == 1 then
						local X,Y,Z = getElementPosition(source)
						local xx,yy,zz = getElementRotation(Gate[NowID])
						local chatSphereX = createColSphere( X,Y,Z, MarkSize[NowID] )
						local nearbyPlayersX = getElementsWithinColShape( chatSphereX, "player" ) 
						destroyElement( chatSphereX )
						if #nearbyPlayersX <= 0 then
							moveObject(Gate[NowID],1500,X,Y,Z,0,90,0,"InOutQuad")
							GateStats[NowID] = 2
							GateTimer[NowID] = setTimer(function(NowID)
								GateStats[NowID] = 0
								GateTimer[NowID] = nil
								local X,Y,Z = getElementPosition(Gate[NowID])
								local xx,yy,zz = getElementRotation(Gate[NowID])
								local chatSphereXX = createColSphere( X,Y,Z, MarkSize[NowID] )
								local nearbyPlayersZx = getElementsWithinColShape( chatSphereXX, "player" ) 
								destroyElement( chatSphereXX )
								if #nearbyPlayersZx >= 1 then
									if GateStats[NowID] == 0 then
										moveObject(Gate[NowID],1500,X,Y,Z,0,-90,0,"InOutQuad")
										GateStats[NowID] = 2
										GateTimer[NowID] = setTimer(function(NowID)
											GateStats[NowID] = 1
											GateTimer[NowID] = nil
										end,1500,1,NowID)
									end
								end
							end,1500,1,NowID)
						end
					end
				end
			end
		end)
		else
			addEventHandler("onMarkerHit",Marker[i],function(hitElement)
				if isElement(hitElement) and getElementType(hitElement) == "player" then
					if getElementInterior(hitElement) == 0 and getElementDimension(hitElement) == 0 then
						local NowID = markID[source]
						if accSys:GetPlayerData(hitElement,"pFaction") == 1 or accSys:GetPlayerData(hitElement,"pFaction") == 2 or accSys:GetPlayerData(hitElement,"pFaction") == 3 or accSys:GetPlayerData(hitElement,"pFaction") == 5 or accSys:GetPlayerData(hitElement,"pFaction") == JobObjects[NowID][8] then
						if GateStats[NowID] == 0 then
							local X,Y,Z = getElementPosition(source)
							moveObject(Gate[NowID],1500,X,Y,Z-ZMove[NowID],0,0,0,"InOutQuad") -- InOutQuad
							GateStats[NowID] = 2
							GateTimer[NowID] = setTimer(function()
								GateStats[NowID] = 1
								GateTimer[NowID] = nil
								local chatSphere = createColSphere( X,Y,Z, MarkSize[NowID] )
								local nearbyPlayers = getElementsWithinColShape( chatSphere, "player" ) 
								destroyElement( chatSphere )
								if #nearbyPlayers <= 0 then
									if GateStats[NowID] == 1 then
										moveObject(Gate[NowID],1500,X,Y,Z,0,0,0,"InOutQuad")
										GateStats[NowID] = 2
										GateTimer[NowID] = setTimer(function()
											GateStats[NowID] = 0
											GateTimer[NowID] = nil
										end,1500,1)
									end
								end
							end,1500,1)
						end
						end
					end
				end
			end)
			
			addEventHandler("onMarkerLeave",Marker[i],function(hitElement)
				if isElement(hitElement) and getElementType(hitElement) == "player" then
					if getElementInterior(hitElement) == 0 and getElementDimension(hitElement) == 0 then
						local NowID = markID[source]
						if GateStats[NowID] == 1 then
							local X,Y,Z = getElementPosition(source)
							local chatSphereX = createColSphere( X,Y,Z, MarkSize[NowID] )
							local nearbyPlayersX = getElementsWithinColShape( chatSphereX, "player" ) 
							destroyElement( chatSphereX )
							if #nearbyPlayersX <= 0 then
								moveObject(Gate[NowID],1500,X,Y,Z,0,0,0,"InOutQuad")
								GateStats[NowID] = 2
								GateTimer[NowID] = setTimer(function()
									GateStats[NowID] = 0
									GateTimer[NowID] = nil
									local chatSphereXX = createColSphere( X,Y,Z, MarkSize[NowID] )
									local nearbyPlayersZx = getElementsWithinColShape( chatSphereXX, "player" ) 
									destroyElement( chatSphereXX )
									if #nearbyPlayersZx >= 1 then
										if GateStats[NowID] == 0 then
											moveObject(Gate[NowID],1500,X,Y,Z-ZMove[NowID],0,0,0,"InOutQuad")
											GateStats[NowID] = 2
											GateTimer[NowID] = setTimer(function()
												GateStats[NowID] = 1
												GateTimer[NowID] = nil
											end,1500,1)
										end
									end
								end,1500,1)
							end
						end
					end
				end
			end)
		end
	end
end

CreateGatesForJobs()


setTimer(function()
triggerClientEvent("reloadbreakables",getRootElement())
end,5000,1)