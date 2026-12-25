running = true

requirementStart = {
"[4L]Scoreboard","[4L]Notification","[4L]Accounts",
"[4L]Core","[4L]Staff",
}

requirementRestart = {
"[4L]Accounts","[4L]Core"
}

defaultStart = {
"[4L]Address","[4L]Admin","[4L]Attach",
"[4L]AirPlane","[4L]Bank","[4L]Biz",
"[4L]Blip","[4L]Capture","[4L]CarSpeed",
"[4L]CPicker","[4L]Cpicker2","[4L]CS",
"[4L]Cuff","[4L]DeathMatchTime","[4L]Drug",
"[4L]DS","[4L]Event","[4L]Faction",
"[4L]Faction-Manager","[4L]Gold-System","[4L]GPS",
"[4L]Hd","[4L]Head","[4L]House",
"[4L]Hud","[4L]Info","[4L]Inventory",
"[4L]Job","[4L]KamionMaterial","[4L]License",
"[4L]Link","[4L]LoadScreen","[4L]Log",
"[4L]Mafia","[4L]Map","[4L]Material",
"[4L]MyPrize","[4L]Neon","[4L]Nock",
"[4L]Paintball","[4L]Panel","[4L]Prison",
"[4L]Private","[4L]Register","[4L]Rent",
"[4L]Rob","[4L]Robs","[4L]Robtest",
"[4L]SafeZone","[4L]Shader","[4L]Shooti",
"[4L]SkinShop","[4L]Speaker","[4L]Speedo",
"[4L]Spoiler","[4L]Staff","[4L]Tune",
"[4L]VineWood","[4L]Voice",
"[4LM]Boni","[4LM]Fs","[4LM]iliya",
"[4LM]IliyaM","[4LM]Sina","[4LM]Taha",
"[4LM]Tekken","[4LM]Thunderking","[4LP]Map",
"[MR]Notification","[web]","",
"AmooThunderking","AntiFlood","AntiLag",
"ATM","bloom_shader","Bug",
"vugghavasi","conguard","Dozdi",
"Drive-By","GanG-1","GanG-2",
"GanG-3","GanG-4","GanG-5",
"GarageM","GozareshBug","ipb",
"mashrob","Mechanic","MiniMap",
"parachute","Poop","Report",
"Siren","Tazer",
}


defaultRestart = {
"[4L]Address","[4L]Admin","[4L]Attach",
"[4L]AirPlane","[4L]Bank","[4L]Biz",
"[4L]Blip","[4L]Capture","[4L]CarSpeed",
"[4L]CPicker","[4L]Cpicker2","[4L]CS",
"[4L]Cuff","[4L]DeathMatchTime","[4L]Drug",
"[4L]DS","[4L]Event","[4L]Faction",
"[4L]Faction-Manager","[4L]Gold-System","[4L]GPS",
"[4L]Hd","[4L]Head","[4L]House",
"[4L]Hud","[4L]Info","[4L]Inventory",
"[4L]Job","[4L]KamionMaterial","[4L]License",
"[4L]Link","[4L]LoadScreen","[4L]Log",
"[4L]Mafia","[4L]Map","[4L]Material",
"[4L]MyPrize","[4L]Neon","[4L]Nock",
"[4L]Paintball","[4L]Panel","[4L]Prison",
"[4L]Private","[4L]Register","[4L]Rent",
"[4L]Rob","[4L]Robs","[4L]Robtest",
"[4L]SafeZone","[4L]Shader","[4L]Shooti",
"[4L]SkinShop","[4L]Speaker","[4L]Speedo",
"[4L]Spoiler","[4L]Staff","[4L]Tune",
"[4L]VineWood","[4L]Voice",
"[4LM]Boni","[4LM]Fs","[4LM]iliya",
"[4LM]IliyaM","[4LM]Sina","[4LM]Taha",
"[4LM]Tekken","[4LM]Thunderking","[4LP]Map",
"[MR]Notification","[web]","",
"AmooThunderking","AntiFlood","AntiLag",
"ATM","bloom_shader","Bug",
"bugghavasi","conguard","Dozdi",
"Drive-By","GanG-1","GanG-2",
"GanG-3","GanG-4","GanG-5",
"GarageM","GozareshBug","ipb",
"mashrob","Mechanic","MiniMap",
"parachute","Poop","Report",
"Siren","Tazer",
}

models = {
"[4L]Vehicles","[4L]Skin","[4L]Wheels",
"[4L]Weapon","[4L]Pickups","[4L]Club",
"[4L]Dance-Floor","[4L]GangSkin","DS",
"FactionSkins",
}

addEventHandler("onResourceStart",resourceRoot,function(resource)
	if resource == getThisResource() then
		setTimer(function()
			for i,v in ipairs(requirementStart) do
				local theResource = getResourceFromName(v)
				if theResource then
					startResource(theResource)
				end
			end
			
			setTimer(function()
				for i,v in ipairs(requirementRestart) do
					local theResource = getResourceFromName(v)
					if theResource then
						restartResource(theResource)
					end
				end
				
				setTimer(function()
					for i,v in ipairs(defaultStart) do
						local theResource = getResourceFromName(v)
						if theResource then
							startResource(theResource)
						end
					end
					
					setTimer(function()
						for i,v in ipairs(defaultRestart) do
							local theResource = getResourceFromName(v)
							if theResource then
								restartResource(theResource)
							end
						end
						
						setTimer(function()
							for i,v in ipairs(models) do
								local theResource = getResourceFromName(v)
								if theResource then
									startResource(theResource)
								end
							end
							setTimer(function() --  Final Timer
								print("4Life MTA Was Loaded Successfully!")
								running = false
							end,10000,1)
						end,10000,1)
					end,10000,1)
				end,10000,1)
			end,10000,1)
		end,5000,1)
	end
end)


addEventHandler("onPlayerConnect",getRootElement(),function()
	if running == true then
		cancelEvent(true,"Server Darhale Load Shodan Ast!")
	end
end)
