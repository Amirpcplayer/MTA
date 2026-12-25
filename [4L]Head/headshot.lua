---------- By Thunderking ----------
---------- Thunderking Always Is Here ----------

addEventHandler("onPlayerDamage", getRootElement(),function (attacker, weapon, bodypart, loss)
	if weapon == 31 or weapon == 30 or weapon == 32 or weapon == 27 or weapon == 22 or weapon == 29 or weapon == 28 or weapon  == 24 or weapon == 34 or weapon == 33 or weapon == 38 or weapon == 26 or weapon == 25 or weapon == 35 then
		if getBodyPartName(bodypart) == "Head" then
			if getElementModel(source) == 229 then
			else
				killPed(source)
				setPedHeadless(source,true)
			end
		end
	end
end)

addEventHandler("onPlayerSpawn",getRootElement(),function()
	if isPedHeadless(source) then
		setPedHeadless(source,false)
	end
end)
---------- By Thunderking ----------
---------- Thunderking Always Is Here ----------