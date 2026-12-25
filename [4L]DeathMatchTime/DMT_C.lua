fixtimer = {}
function shootProjectile()
	if fixtimer[localPlayer] then
		return 
	end
	fixtimer[localPlayer] = setTimer(function(localPlayer)
		fixtimer[localPlayer] = nil
	end,2000,1,localPlayer)
	local vehicle = getPedOccupiedVehicle(localPlayer)
	if getElementModel(vehicle) == 433 then
		local x, y, z = getElementPosition(vehicle)
		createProjectile(vehicle,19,x,y,z)
		createProjectile(vehicle,19,x,y,z+2.5)
	end
end
bindKey("vehicle_fire", "down", shootProjectile)