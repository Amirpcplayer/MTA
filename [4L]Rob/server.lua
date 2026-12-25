local accSys = exports["[4L]Accounts"]
local miscSys = exports['[4L]Core']
local hackeddoor = false
local objects = {}
local robdel = {[1] = {0, 0, 0}, [2] = {5, 5, 5}, [3] = {10, 10, 10},}

--[CMD Ha : /rob - /party - /invite - /accept - /hack - /bomb - /hack2 - /leave - /rinv]


addEvent('destroyel', true)
addEventHandler(
	'destroyel',
	root,
	function(thePlayer)
	end
)

addEvent('openkondaro', true)
addEventHandler(
	'openkondaro',
	root,
	function()
		hackeddoor = true
		triggerClientEvent('hackedone', root)
	end
)

addEvent('openkondaro2', true)
addEventHandler(
	'openkondaro2',
	root,
	function(thePlayer)
		triggerClientEvent('playBombSound2', root)
	end
)

function player_Wasted(ammo, attacker, weapon, bodypart)
	if getElementData(source, 'pInRob') == true then
		setElementData(source, 'pInRob', false)
		setElementData(source, 'pTakedMoney', false)

		destroyElement(objects[source][1])
		destroyElement(objects[source][2])
	end
end
addEventHandler('onPlayerWasted', root, player_Wasted)

function playSoundClient(Player,soundPath)
    triggerClientEvent(Player,"Rob:PlaySound:Rob",Player,Player,soundPath)
end

function blippp(x, y, z, thePlayer)
	x = tonumber(x)
	y = tonumber(y)
	z = tonumber(z)
	local delmarker = createMarker(x, y, z, 'checkpoint', 4.0, 255, 0, 0, 255, thePlayer)
	local blip = createBlip(x, y, z, 41)
	setElementVisibleTo(blip, root, false)
	setElementVisibleTo(blip, thePlayer, true)
	setElementInterior(delmarker, 0)
	setElementDimension(delmarker, 0)

	addEventHandler(
		'onMarkerHit',
		delmarker,
		function(hitElement)
			if hitElement and getElementType(hitElement) == 'player' and hitElement == thePlayer and getElementData(thePlayer, 'pInRob') == true then
				local lp = hitElement
				setElementData(thePlayer, 'pInRob', false)
				setElementData(thePlayer, 'pTakedMoney', false)
				destroyElement(delmarker)
				destroyElement(blip)
                RobMoney = math.random(120000, 122000)
				givePlayerMoney(thePlayer, RobMoney)
				local skinesh = accSys:GetPlayerData(thePlayer, 'pSkin')
				setElementModel(thePlayer, tonumber(skinesh))
				destroyElement(objects[thePlayer][1])
				destroyElement(objects[thePlayer][2])
				triggerClientEvent(thePlayer,"Rob:StopSound:Rob",thePlayer,thePlayer,"music.mp3")
				if tonumber(accSys:GetPlayerData(thePlayer, 'pFaction')) == 0 then
					setElementModel(thePlayer, tonumber(accSys:GetPlayerData(thePlayer, 'pSkin')))
				else
					setElementModel(thePlayer, tonumber(accSys:GetPlayerData(thePlayer, 'pFactionSkin')))
				end
				table.remove(objects[thePlayer])
				outputChatBox('#00ff00Kif Ra Tahvil Dadid => '..RobMoney..'$', thePlayer, 0, 255, 0, true)
			end
		end
	)
end

local tedadpfr = 4
local inParty = {}
local partyLeader = {}
local partySlots = {}
local robhapping = false
local inrobboys = {}
local bombterkide = false

for i, p in ipairs(getElementsByType('player')) do
	setElementData(p, 'pRobLeader', nil)
	setElementData(p, 'pInRob', nil)
	setElementData(p, 'moneybag', nil)
	setElementData(p, 'pTakedMoney', nil)
	setElementData(p, 'pInviteShod', nil)
end

local finalshow

addCommandHandler(
	'rob',
	function(thePlayer, command)
		if not getElementData(thePlayer, 'loggedIn') then
			return false
		end
		if not inParty[thePlayer] then
			outputChatBox('#ff0000Shoma Dar Party Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
		if not partyLeader[thePlayer] then
			outputChatBox('#ff0000Shoma Leadere Party Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
		if partySlots[thePlayer] ~= tedadpfr then
			outputChatBox('#ff0000Tedade Shoma 4 Nafar Nist!', thePlayer, 255, 255, 255, true)
			return false
		end
		if robhapping == true then
			outputChatBox('#ff0000Sandogh Haye Bank Poli Nadarand!', thePlayer, 255, 255, 255, true)
			return false
		end
		for x = 1, tedadpfr do
			local p = getElementData(thePlayer, 'p' .. x)
			local p = miscSys:findPlayer(thePlayer,p)
			if getPlayerWantedLevel(p) > 0 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Wanted Darad!', thePlayer, 255, 255, 255, true)
				return false
			end
		end
		for x = 1, tedadpfr do
			local p = getElementData(thePlayer, 'p' .. x)
			local p = miscSys:findPlayer(thePlayer,p)
			if tonumber(accSys:GetPlayerData(p, 'pRp')) < 20 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' RP Nadarad!', thePlayer, 255, 255, 255, true)
				return false
			end
		end

		for x = 1, tedadpfr do
			local p = getElementData(thePlayer, 'p' .. x)
			local p = miscSys:findPlayer(thePlayer,p)
			if tonumber(accSys:GetPlayerData(p, 'pFaction')) == 1 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Police!', thePlayer, 255, 255, 255, true)
				return false
			elseif tonumber(accSys:GetPlayerData(p, 'pFaction')) == 2 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Police!', thePlayer, 255, 255, 255, true)
				return false
			elseif tonumber(accSys:GetPlayerData(p, 'pFaction')) == 3 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Police!', thePlayer, 255, 255, 255, true)
				return false
			elseif tonumber(accSys:GetPlayerData(p, 'pLevel')) < 3 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Level (3) Nist!', thePlayer, 255, 255, 255, true)
				return false
			elseif tonumber(accSys:GetPlayerData(p, 'pJailTime')) > 0 then
				outputChatBox('#ff0000' .. getPlayerName(p) .. ' Zendani Mibashad!', thePlayer, 255, 255, 255, true)
				return false
			end
		end

		local dim = getElementDimension(thePlayer)
		local int = getElementInterior(thePlayer)
		local x, y, z = getElementPosition(thePlayer)
		local dis = getDistanceBetweenPoints3D(327.0546875 ,169.07421875 ,1095.6328125, x, y, z)
		setElementData(thePlayer, 'pRobLeader', true)
		if dis < 3 and dim == 0 and int == 3 then
			robhapping = true
			for x = 1, tedadpfr do
				local p = getElementData(thePlayer, 'p' .. x)
				local p = miscSys:findPlayer(thePlayer,p)
				outputChatBox('#00ff00Dozdi Az Bank Shoro Shod! ', p, 255, 255, 255, true)
				playSoundClient(p,"music.mp3")
				setElementData(p, 'pInRob', true)
				setElementData(p, 'pTakedMoney', false)
				local crp = tonumber(accSys:GetPlayerData(p, 'pRp'))
				local ncrp = crp - 20
				accSys:SetPlayerData(p, 'pRp', ncrp)
				setElementModel(p, 46)
				giveWeapon(p, 24, 15)
				setPlayerWantedLevel(p, 6)
                setTimer(
					function()
						restartResource(getThisResource())
					end,
					1800000,
					1
				)
			end
			--triggerClientEvent('robstarted', root)
		else
			outputChatBox('#ff0000Shoma Nazdike Dar Bank Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
	end
)

addCommandHandler(
	'hack',
	function(thePlayer, command)
		if not getElementData(thePlayer, 'loggedIn') then
			return false
		end
		if getElementData(thePlayer, 'pInRob') ~= true then
			outputChatBox('#ff0000 Shoma Dar Rob Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
		if hackeddoor == true then
			return false
		end
		local dim = getElementDimension(thePlayer)
		local int = getElementInterior(thePlayer)
		local x, y, z = getElementPosition(thePlayer)
		local dis = getDistanceBetweenPoints3D(327.0546875 ,169.07421875 ,1095.6328125, x, y, z)
		setElementData(thePlayer, 'pRobLeader', true)
		if dis < 3 and dim == 0 and int == 3 then
			triggerClientEvent('goesforhack2', thePlayer)
		else
			outputChatBox('#ff0000 Shoma Nazdike Dare Amniatie Bank Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
	end
)

local marker1 = createMarker(324.39297485352 ,196.220703125 ,1100.5, 'cylinder', 1.0, 255, 0, 0, 100)
local marker2 = createMarker(322.42422485352 ,200.291015625 ,1100.5, 'cylinder', 1.0, 255, 0, 0, 100)
local marker3 = createMarker(325.42422485352 ,200.4365234375 ,1100.5, 'cylinder', 1.0, 255, 0, 0, 100)
local marker4 = createMarker(328.32559204102 ,200.251953125 ,1100.5, 'cylinder', 1.0, 255, 0, 0, 100)
setElementInterior(marker1, 3)
setElementInterior(marker2, 3)
setElementInterior(marker3, 3)
setElementInterior(marker4, 3)
setElementDimension(marker1, 0)
setElementDimension(marker2, 0)
setElementDimension(marker3, 0)
setElementDimension(marker4, 0)

function marker1hit(thePlayer, M)
	if getElementType(thePlayer) == 'player' and getElementData(thePlayer, 'pInRob') == true and getElementData(thePlayer, 'pTakedMoney') ~= true then
		setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
		destroyElement(marker1)
		setElementData(thePlayer, 'pTakedMoney', true)
		setTimer(
			function()
				setPedAnimation(thePlayer)
				outputChatBox('#00ff00 Pol Ha Jamavri Shodand , Hala Ba Mashin Haye Posht Bank Boro Va Tahvileshun Bede!', thePlayer, 255, 255, 255, true)
				local x, y, z = getElementPosition(thePlayer)
				local objPick = createObject(1550, 0, 0, 0)
				setElementInterior(objPick, 3)
				setElementDoubleSided(objPick, true)
				exports["[4L]Attach"]:attachElementToBone(objPick, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)
				local objPick2 = createObject(1550, 0, 0, 0)
				setElementInterior(objPick2, 0)
				setElementDoubleSided(objPick2, true)
				exports["[4L]Attach"]:attachElementToBone(objPick2, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)

				objects[thePlayer] = {objPick2, objPick}
				blippp(robdel[finalshow][1], robdel[finalshow][2], robdel[finalshow][3], thePlayer)
			end,
			5000,
			1
		)
	end
end

function marker2hit(thePlayer, M)
	if getElementType(thePlayer) == 'player' and getElementData(thePlayer, 'pInRob') == true and getElementData(thePlayer, 'pTakedMoney') ~= true then
		setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
		destroyElement(marker2)
		setElementData(thePlayer, 'pTakedMoney', true)
		setTimer(
			function()
				setPedAnimation(thePlayer)
				outputChatBox('#00ff00 Pol Ha Jamavri Shodand , Hala Ba Mashin Haye Posht Bank Boro Va Tahvileshun Bede!', thePlayer, 255, 255, 255, true)
				local x, y, z = getElementPosition(thePlayer)
				local objPick = createObject(1550, 0, 0, 0)
				setElementInterior(objPick, 3)
				setElementDoubleSided(objPick, true)
				exports["[4L]Attach"]:attachElementToBone(objPick, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)
				local objPick2 = createObject(1550, 0, 0, 0)
				setElementInterior(objPick2, 0)
				setElementDoubleSided(objPick2, true)
				exports["[4L]Attach"]:attachElementToBone(objPick2, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)
				objects[thePlayer] = {objPick2, objPick}
				blippp(robdel[finalshow][1], robdel[finalshow][2], robdel[finalshow][3], thePlayer)
			end,
			5000,
			1
		)
	end
end

function marker3hit(thePlayer, M)
	if getElementType(thePlayer) == 'player' and getElementData(thePlayer, 'pInRob') == true and getElementData(thePlayer, 'pTakedMoney') ~= true then
		setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
		destroyElement(marker3)
		setElementData(thePlayer, 'pTakedMoney', true)
		setTimer(
			function()
				setPedAnimation(thePlayer)
				outputChatBox('#00ff00 Pol Ha Jamavri Shodand , Hala Ba Mashin Haye Posht Bank Boro Va Tahvileshun Bede!', thePlayer, 255, 255, 255, true)
				local x, y, z = getElementPosition(thePlayer)
				local objPick = createObject(1550, 0, 0, 0)
				setElementInterior(objPick, 3)
				setElementDoubleSided(objPick, true)
				exports["[4L]Attach"]:attachElementToBone(objPick, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)

				local objPick2 = createObject(1550, 0, 0, 0)
				setElementInterior(objPick2, 0)
				setElementDoubleSided(objPick2, true)
				exports["[4L]Attach"]:attachElementToBone(objPick2, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)
				objects[thePlayer] = {objPick2, objPick}
				blippp(robdel[finalshow][1], robdel[finalshow][2], robdel[finalshow][3], thePlayer)
			end,
			5000,
			1
		)
	end
end

function marker4hit(thePlayer, M)
	if getElementType(thePlayer) == 'player' and getElementData(thePlayer, 'pInRob') == true and getElementData(thePlayer, 'pTakedMoney') ~= true then
		setPedAnimation(thePlayer, 'bomber', 'bom_plant', -1)
		destroyElement(marker4)
		setElementData(thePlayer, 'pTakedMoney', true)
		setTimer(
			function()
				setPedAnimation(thePlayer)
				setElementRotation(thePlayer, 0, 0, 0)
				outputChatBox('#00ff00 Pol Ha Jamavri Shodand , Hala Ba Mashin Haye Posht Bank Boro Va Tahvileshun Bede!', thePlayer, 255, 255, 255, true)
				local x, y, z = getElementPosition(thePlayer)
				local objPick = createObject(1550, 0, 0, 0)
				setElementInterior(objPick, 3)
				setElementDoubleSided(objPick, true)
				exports["[4L]Attach"]:attachElementToBone(objPick, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)

				local objPick2 = createObject(1550, 0, 0, 0)
				setElementInterior(objPick2, 0)
				setElementDoubleSided(objPick2, true)
				exports["[4L]Attach"]:attachElementToBone(objPick2, thePlayer, 5, 0.15, -0.25, 0, -100, 0, 0)
				objects[thePlayer] = {objPick2, objPick}
				blippp(robdel[finalshow][1], robdel[finalshow][2], robdel[finalshow][3], thePlayer)
			end,
			5000,
			1
		)
	end
end

addEventHandler('onMarkerHit', marker1, marker1hit)
addEventHandler('onMarkerHit', marker2, marker2hit)
addEventHandler('onMarkerHit', marker3, marker3hit)
addEventHandler('onMarkerHit', marker4, marker4hit)

addCommandHandler(
	'bomb',
	function(thePlayer, command)
		if not getElementData(thePlayer, 'loggedIn') then
			return false
		end
		if getElementData(thePlayer, 'pInRob') == true then
			if bombterkide == true then
				return false
			end
			local dim = getElementDimension(thePlayer)
			local int = getElementInterior(thePlayer)
			bombterkide = true
			local x, y, z = getElementPosition(thePlayer)
			local dis = getDistanceBetweenPoints3D(324.61053466797 ,163.6 ,1101.4057617188, x, y, z)
			if dis < 1 and dim == 0 and int == 3 then
				setPedAnimation(thePlayer, 'bomber', 'bom_plant')
				triggerClientEvent('startFireMinigun', root)
				setTimer(
					function()
						triggerClientEvent('playBombSound', root)

						setElementDimension(marker1, 0)
						setElementDimension(marker2, 0)
						setElementDimension(marker4, 0)
						setElementDimension(marker3, 0)
						finalshow = math.random(1, #robdel)

						local van = createVehicle(467, 1432.53515625 ,-962.2724609375 ,36.312313079834)
						setElementRotation(van, 0, 0, 90)
						setVehicleColor(van, 0, 0, 0)
						function enterVehicle(player, seat, jacked)
							if source == van and getElementData(player, 'pInRob') ~= true then
								outputChatBox('#ff0000 In Khodro Baraye Dozda Bank Mibashad!', player, 255, 255, 255, true)
								cancelEvent()
								return false
							end
						end
						addEventHandler('onVehicleStartEnter', root, enterVehicle)

						setTimer(
							function()
								destroyElement(van)
							end,
							1800000,
							1
						)
						setTimer(
							function()
								destroyElement(pars)
							end,
							1800000,
							1
						)
						setPedAnimation(thePlayer)
					end,
					7000,
					1
				)
			else
				outputChatBox('#ff0000 Shoma Nazdike Dare Amniatie Bank Nisti!', thePlayer, 255, 255, 255, true)
				bombterkide = nil
				return false
			end
		else
			outputChatBox('#ff0000 Shoma Dar Rob Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
	end
)

local inPartyP = {}
addCommandHandler(
	'party',
	function(thePlayer, command)
		if inParty[thePlayer] ~= true then
			inParty[thePlayer] = true
			partyLeader[thePlayer] = true
			partySlots[thePlayer] = 1
			setElementData(thePlayer, 'p1', getPlayerName(thePlayer))
			setElementData(thePlayer, 'pInviteShode', true)
			triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'))

			outputChatBox('#00ff00 Gorohe Dozdi Az Bank Ba Movafaqiat Sakhte Shod!', thePlayer, 255, 255, 255, true)
		else
			outputChatBox('#ff0000 Shoma Dar Hale Hazer Dar Yek Party Hastid!', thePlayer, 255, 255, 255, true)
		end
	end
)
fasele = 6

for i, p in ipairs(getElementsByType('player')) do
	setElementData(p, 'havepartyinv', nil)
	setElementData(p, 'whoparty', nil)
	setElementData(p, 'havepartyinv', nil)
	setElementData(p, 'accepted', nil)
	setElementData(p, 'sloteparty', nil)
end

addCommandHandler(
	'ainv',
	function(thePlayer, command, player)
		local find = miscSys:findPlayer(thePlayer,player)
		if find then
			if getElementData(find, 'havepartyinv') == true and getElementData(thePlayer, 'havepartyinv') == true and getElementData(thePlayer, 'whoparty') == getPlayerName(find) and getElementData(thePlayer, 'accepted') == false then
				if inParty[thePlayer] == true then
					outputChatBox('#ff0000 Shoma Dar Hale Hazer Dar Yek Party Hastid!', thePlayer, 255, 255, 255, true)
					return false
				end

				setElementData(thePlayer, 'accepted', true)
				if getElementData(thePlayer, 'partyslote') == 1 then
					setTimer(
						function()
							if getElementData(thePlayer, 'accepted') == true then
								outputChatBox('#00ff00 Shoma Varede Gorohe Dozdi Az Bank Shodid!', thePlayer, 255, 255, 255, true)
								outputChatBox('#00ff00 Darkhaste Shoma Tavasote ' .. getPlayerName(thePlayer) .. ' Taiid Shod!', find, 255, 255, 255, true)
								setElementData(thePlayer, 'partyslote', nil)
								setElementData(thePlayer, 'havepartyinv', nil)
								setElementData(thePlayer, 'whoparty', nil)
								setElementData(find, 'havepartyinv', nil)
								setElementData(thePlayer, 'accepted', nil)
								partySlots[find] = 2
								inParty[thePlayer] = true
								setElementData(find, 'p2', getPlayerName(thePlayer))
								setElementData(thePlayer, 'partyLeaderesh', find)
								triggerClientEvent('HidePartyPanel', find)
								triggerClientEvent('ShowPartyPanel', find, find, getElementData(find, 'p1'), getElementData(find, 'p2'))
								triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(find, 'p1'), getElementData(find, 'p2'))
							else
							end
						end,
						1,
						1
					)
				elseif getElementData(thePlayer, 'partyslote') == 2 then
					outputChatBox('#00ff00 Shoma Varede Gorohe Dozdi Az Bank Shodid!', thePlayer, 255, 255, 255, true)
					outputChatBox('#00ff00 Darkhaste Shoma Tavasote ' .. getPlayerName(thePlayer) .. ' Taiid Shod!', find, 255, 255, 255, true)
					setElementData(thePlayer, 'havepartyinv', nil)
					setElementData(thePlayer, 'whoparty', nil)
					setElementData(find, 'havepartyinv', nil)
					setElementData(thePlayer, 'partyslote', nil)
					setElementData(thePlayer, 'accepted', nil)
					partySlots[find] = 3
					inParty[thePlayer] = true
					setElementData(thePlayer, 'partyLeaderesh', find)
					setElementData(find, 'p3', getPlayerName(thePlayer))
					triggerClientEvent('HidePartyPanel', find)
					local thePlayerd = miscSys:findPlayer(thePlayer,getElementData(find, 'p2'))
					triggerClientEvent('HidePartyPanel', thePlayerd)
					triggerClientEvent('ShowPartyPanel', find, find, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'))
					triggerClientEvent('ShowPartyPanel', thePlayerd, thePlayerd, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'))
					setElementData(thePlayer, 'partyLeaderesh', find)
					triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'))
				elseif getElementData(thePlayer, 'partyslote') == 3 then
					outputChatBox('#00ff00 Shoma Varede Gorohe Dozdi Az Bank Shodid!', thePlayer, 255, 255, 255, true)
					outputChatBox('#00ff00 Darkhaste Shoma Tavasote ' .. getPlayerName(thePlayer) .. ' Taiid Shod!', find, 255, 255, 255, true)
					setElementData(thePlayer, 'havepartyinv', nil)
					setElementData(thePlayer, 'whoparty', nil)
					setElementData(find, 'havepartyinv', nil)
					setElementData(thePlayer, 'partyslote', nil)
					setElementData(thePlayer, 'accepted', nil)
					partySlots[find] = 4
					inParty[thePlayer] = true
					setElementData(find, 'p4', getPlayerName(thePlayer))
					triggerClientEvent('HidePartyPanel', find)
					setElementData(thePlayer, 'partyLeaderesh', find)
					local thePlayerd = miscSys:findPlayer(thePlayer,getElementData(find, 'p2'))
					local thePlayerdd = miscSys:findPlayer(thePlayer,getElementData(find, 'p3'))
					triggerClientEvent('HidePartyPanel', thePlayerd)
					triggerClientEvent('HidePartyPanel', thePlayerdd)
					triggerClientEvent('ShowPartyPanel', find, find, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'), getElementData(find, 'p4'))
					triggerClientEvent('ShowPartyPanel', thePlayerd, thePlayerd, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'), getElementData(find, 'p4'))
					triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'), getElementData(find, 'p4'))
					triggerClientEvent('ShowPartyPanel', thePlayerdd, thePlayerdd, getElementData(find, 'p1'), getElementData(find, 'p2'), getElementData(find, 'p3'), getElementData(find, 'p4'))
				end
			else
				outputChatBox('#ff0000 Shoma Az In Shakhs Darkhasti Nadarid!', thePlayer, 255, 255, 255, true)
				return false
			end
		else
			outputChatBox('#ff0000 In player nist!', thePlayer, 255, 255, 255, true)
		end
	end
)

addCommandHandler(
	'inv',
	function(thePlayer, command, player)
		local find = miscSys:findPlayer(thePlayer,player)
		if partyLeader[thePlayer] == true then
			if player then
				if find then
					if getElementData(thePlayer, 'havepartyinv') == true or getElementData(find, 'havepartyinv') == true then
						outputChatBox('#ff0000 Shoma Ya Fard Ye Darkhaste Faal Darid!', thePlayer, 255, 255, 255, true)
						return false
					end
					if find == thePlayer then
						outputChatBox('#ff0000 Shoma Nemitavanid Khodetun Ro Invite Konid!', thePlayer, 255, 255, 255, true)
						return false
					end
					if partySlots[thePlayer] == 1 then
						local dim = getElementDimension(thePlayer)
						local int = getElementInterior(thePlayer)
						local x, y, z = getElementPosition(thePlayer)
						local dim2 = getElementDimension(find)
						local int2 = getElementInterior(find)
						local x2, y2, z2 = getElementPosition(find)
						local dis = getDistanceBetweenPoints3D(x, y, z, x2, y2, z2)

						if not (dis < 5 and dim == dim2 and int == int2) then
							outputChatBox('#ff0000 Shoma Nazdike Player Nisti!', thePlayer, 255, 255, 255, true)
							return false
						end

						setElementData(find, 'havepartyinv', true)
						setElementData(find, 'whoparty', getPlayerName(thePlayer))
						setElementData(thePlayer, 'havepartyinv', true)
						setElementData(find, 'accepted', false)
						setElementData(find, 'partyslote', 1)
						outputChatBox('#00ff00 Shoma ' .. getPlayerName(find) .. ' Ra Be Goroh Davat Kardid!', thePlayer, 255, 255, 255, true)
						outputChatBox('#00ff00 ' .. getPlayerName(thePlayer) .. ' Shoma Ro Gorohe Dozdi Az Bank Davat Kard!', find, 255, 255, 255, true)
						outputChatBox('#bababaBaraye Vorod : /ainv <PartOFName/ID>', find, 255, 255, 255, true)
						setTimer(
							function()
								setElementData(thePlayer, 'havepartyinv', nil)
								setElementData(thePlayer, 'whoparty', nil)
								setElementData(find, 'havepartyinv', nil)
								setElementData(thePlayer, 'accepted', nil)
								setElementData(find, 'partyslote', nil)
							end,
							30000,
							1
						)
					elseif partySlots[thePlayer] == 2 then
						local dim = getElementDimension(thePlayer)
						local int = getElementInterior(thePlayer)
						local x, y, z = getElementPosition(thePlayer)
						local dim2 = getElementDimension(find)
						local int2 = getElementInterior(find)
						local x2, y2, z2 = getElementPosition(find)
						local dis = getDistanceBetweenPoints3D(x, y, z, x2, y2, z2)

						if not (dis < 5 and dim == dim2 and int == int2) then
							outputChatBox('#ff0000 Shoma Nazdike Player Nisti!', thePlayer, 255, 255, 255, true)
							return false
						end
						setElementData(find, 'havepartyinv', true)
						setElementData(find, 'whoparty', getPlayerName(thePlayer))
						setElementData(thePlayer, 'havepartyinv', true)
						setElementData(find, 'accepted', false)
						setElementData(find, 'partyslote', 2)
						outputChatBox('#00ff00 Shoma ' .. getPlayerName(find) .. ' Ra Be Goroh Davat Kardid!', thePlayer, 255, 255, 255, true)
						outputChatBox('#00ff00 ' .. getPlayerName(thePlayer) .. ' Shoma Ro Gorohe Dozdi Az Bank Davat Kard!', find, 255, 255, 255, true)
						outputChatBox('#bababaBaraye Vorod : /ainv <PartOFName/ID>', find, 255, 255, 255, true)

						setTimer(
							function()
								setElementData(thePlayer, 'havepartyinv', nil)
								setElementData(thePlayer, 'whoparty', nil)
								setElementData(find, 'havepartyinv', nil)
								setElementData(thePlayer, 'accepted', nil)
								setElementData(find, 'partyslote', nil)
							end,
							30000,
							1
						)
					elseif partySlots[thePlayer] == 3 then
						local dim = getElementDimension(thePlayer)
						local int = getElementInterior(thePlayer)
						local x, y, z = getElementPosition(thePlayer)
						local dim2 = getElementDimension(find)
						local int2 = getElementInterior(find)
						local x2, y2, z2 = getElementPosition(find)

						local dis = getDistanceBetweenPoints3D(x, y, z, x2, y2, z2)

						if not (dis < 5 and dim == dim2 and int == int2) then
							outputChatBox('#ff0000 Shoma Nazdike Player Nisti!', thePlayer, 255, 255, 255, true)
							return false
						end
						setElementData(find, 'havepartyinv', true)
						setElementData(find, 'whoparty', getPlayerName(thePlayer))
						setElementData(thePlayer, 'havepartyinv', true)
						setElementData(find, 'accepted', false)
						outputChatBox("#00ff00 Shoma '" .. getPlayerName(find) .. "' Be Goroh Davat Kardid!", thePlayer, 255, 255, 255, true)
						outputChatBox('#00ff00 ' .. getPlayerName(thePlayer) .. ' Shoma Ro Gorohe Dozdi Az Bank Davat Kard!', find, 255, 255, 255, true)
						outputChatBox('#bababaBaraye Vorod : /ainv <PartOFName/ID>', find, 255, 255, 255, true)
						setElementData(find, 'partyslote', 3)
						setTimer(
							function()
								setElementData(find, 'havepartyinv', nil)
								setElementData(find, 'whoparty', nil)
								setElementData(thePlayer, 'havepartyinv', nil)
								setElementData(find, 'accepted', nil)
								setElementData(find, 'partyslote', nil)
							end,
							30000,
							1
						)
					else
						outputChatBox('#ff0000 In Party Por Mibashad!', thePlayer, 255, 255, 255, true)
					end
				else
					outputChatBox('#ff0000 In player nist!', thePlayer, 255, 255, 255, true)
				end
			else
				outputChatBox('Bezan /rinv <PartOfName/ID>', thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox('#ff0000 Baraye Inkar Bayad Leadere Party Bashid!', thePlayer, 255, 255, 255, true)
		end
	end
)

function pkick(thePlayer, command, player, kicked)
	local find = miscSys:findPlayer(thePlayer,player)
	if partyLeader[thePlayer] == true then
		if player then
			if find then
				if getElementData(find, 'partyLeaderesh') ~= thePlayer then
					outputChatBox('#ff0000 In Shakhs Dar Partye Shoma Nist!', thePlayer, 255, 255, 255, true)
					return false
				end
				local kicked = (kicked == 'No' and 'No' or 'Yes')
				if getElementData(thePlayer, 'p2') == getPlayerName(find) then
					if kicked and kicked ~= 'No' then
						outputChatBox('#ff0000 Shoma Az Party Kick Shodid!', find, 255, 255, 255, true)
						outputChatBox('#00ff00 Shoma ' .. getPlayerName(find) .. ' Ra Az Party Kick Kardid!', thePlayer, 255, 255, 255, true)
					end
					partySlots[thePlayer] = partySlots[thePlayer] - 1
					removeElementData(thePlayer, 'p2')
					if getElementData(thePlayer, 'p3') then
						setElementData(thePlayer, 'p2', getElementData(thePlayer, 'p3'))
						removeElementData(thePlayer, 'p3')
						if getElementData(thePlayer, 'p4') then
							setElementData(thePlayer, 'p3', getElementData(thePlayer, 'p4'))
							removeElementData(thePlayer, 'p4')
							triggerClientEvent('HidePartyPanel', root)
							triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
							local secondguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p2'))
							local thirdguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p3'))
							triggerClientEvent('ShowPartyPanel', secondguy, secondguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
							triggerClientEvent('ShowPartyPanel', thirdguy, thirdguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
						else
							triggerClientEvent('HidePartyPanel', root)
							triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'))
							local secondguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p2'))
							triggerClientEvent('ShowPartyPanel', secondguy, secondguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'))
						end
					else
						triggerClientEvent('HidePartyPanel', root)
						triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'))
					end
				elseif getElementData(thePlayer, 'p3') == getPlayerName(find) then
					partySlots[thePlayer] = partySlots[thePlayer] - 1
					if kicked and kicked ~= 'No' then
						outputChatBox('#ff0000 Shoma Az Party Kick Shodid!', find, 255, 255, 255, true)
						outputChatBox('#00ff00 Shoma ' .. getPlayerName(find) .. ' Ra Az Party Kick Kardid!', thePlayer, 255, 255, 255, true)
					end
					removeElementData(thePlayer, 'p3')

					if getElementData(thePlayer, 'p4') then
						setElementData(thePlayer, 'p3', getElementData(thePlayer, 'p4'))
						removeElementData(thePlayer, 'p4')
						triggerClientEvent('HidePartyPanel', root)
						triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
						local secondguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p2'))
						local thirdguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p3'))
						triggerClientEvent('ShowPartyPanel', secondguy, secondguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
						triggerClientEvent('ShowPartyPanel', thirdguy, thirdguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
					else
						triggerClientEvent('HidePartyPanel', root)
						triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'))
						local secondguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p2'))
						triggerClientEvent('ShowPartyPanel', secondguy, secondguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'))
					end
				elseif getElementData(thePlayer, 'p4') == getPlayerName(find) then
					partySlots[thePlayer] = partySlots[thePlayer] - 1
					if kicked and kicked ~= 'No' then
						outputChatBox('#ff0000 Shoma Az Party Kick Shodid!', find, 255, 255, 255, true)
						outputChatBox('#00ff00 Shoma ' .. getPlayerName(find) .. ' Ra Az Party Kick Kardid!', thePlayer, 255, 255, 255, true)
					end
					removeElementData(thePlayer, 'p4')
					triggerClientEvent('HidePartyPanel', root)
					triggerClientEvent('ShowPartyPanel', thePlayer, thePlayer, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
					local secondguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p2'))
					triggerClientEvent('ShowPartyPanel', secondguy, secondguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
					local thirdguy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p3'))
					triggerClientEvent('ShowPartyPanel', thirdguy, thirdguy, getElementData(thePlayer, 'p1'), getElementData(thePlayer, 'p2'), getElementData(thePlayer, 'p3'))
				else
					outputChatBox('#ff0000Error!', thePlayer, 255, 255, 255, true)
					return false
				end
				if kicked and kicked ~= 'No' then
					for i = 1, partySlots[thePlayer] do
						local guy = miscSys:findPlayer(thePlayer,getElementData(thePlayer, 'p' .. i))
						outputChatBox('#ff0000 Player ' .. getPlayerName(find) .. ' Tavasote ' .. getPlayerName(thePlayer), ' Az Party Kick Shod !', guy, 255, 255, 255, true)
					end
				end
			else
				outputChatBox('#ff0000 In player nist!', thePlayer, 255, 255, 255, true)
			end
		else
			outputChatBox('Bezan /rinv <PartOfName/ID>', thePlayer, 255, 255, 255, true)
		end
	else
		outputChatBox('#ff0000 Baraye Inkar Bayad Leadere Party Bashid!', thePlayer, 255, 255, 255, true)
	end
end
addCommandHandler('rinv', pkick)

addCommandHandler(
	'leave',
	function(thePlayer, command)
		if inParty[thePlayer] == true then
			if partyLeader[thePlayer] ~= true then
				inParty[thePlayer] = nil
				pkick(getElementData(thePlayer, 'partyLeaderesh'), 'pkick', getPlayerName(thePlayer), 'No')
				outputChatBox('#ff0000 Shoma Az Party Left Dadid!', thePlayer, 125, 125, 125, true)
			else
				inParty[thePlayer] = nil
				partyLeader[thePlayer] = nil

				for x = 0, 5 do
					local p = getElementData(thePlayer, 'p' .. x)
					if p then 
						local p = miscSys:findPlayer(thePlayer,p)
						if p then 
							triggerClientEvent('HidePartyPanel', p)
							inParty[p] = nil
							setElementData(p, 'pInviteShode', nil)
							outputChatBox('#ff0000 Shoma Az Party Left Dadid Va Party Pak Shod!', p, 255, 255, 255, true)
						end
					end
				end
				inPartyP[thePlayer] = nil
				setElementData(thePlayer, 'pInviteShode', nil)
			end
		else
			outputChatBox('#ff0000 Baraye Inkar Bayad Dar Party Bashid!', thePlayer, 255, 255, 255, true)
		end
	end
)

local hacked = false

addCommandHandler(
	'hack2',
	function(thePlayer, command)
		if not getElementData(thePlayer, 'loggedIn') then
			return false
		end
		if getElementData(thePlayer, 'pInRob') == true then
			local dim = getElementDimension(thePlayer)
			local int = getElementInterior(thePlayer)
			hacked = true
			local x, y, z = getElementPosition(thePlayer)
			local dis = getDistanceBetweenPoints3D(326.84317016602 ,181.0859375 ,1101.4156494141, x, y, z)
			if dis < 2 and dim == 0 and int == 3 then
				triggerClientEvent('goesforhack', thePlayer)
			else
				outputChatBox('#ff0000 Shoma Nazdike Dare Amniatie Bank Nisti!', thePlayer, 255, 255, 255, true)
				hacked = nil
				return false
			end
		else
			outputChatBox('#ff0000 Shoma Dar Rob Nisti!', thePlayer, 255, 255, 255, true)
			return false
		end
	end
)