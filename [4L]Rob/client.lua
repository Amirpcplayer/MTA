local uSound = nil

local screenW, screenH = guiGetScreenSize()

function createPartyPanel()
	partyBG = guiCreateStaticImage(screenW / 2 - 215, screenH - 167, 430, 150, 'Data/Party.png', false)
	name1 = guiCreateLabel(0.21, 0.42 - 0.01, 0.27, 0.22, 'X', true, partyBG)
	local font0_Font = guiCreateFont('Data/Font.ttf', 13)
	guiSetFont(name1, font0_Font)
	name2 = guiCreateLabel(0.21, 0.70 - 0.016, 0.27, 0.21, 'X', true, partyBG)
	guiSetFont(name2, font0_Font)
	name3 = guiCreateLabel(0.69, 0.42 - 0.01, 0.27, 0.22, 'X', true, partyBG)
	guiSetFont(name3, font0_Font)
	name4 = guiCreateLabel(0.69, 0.70, 0.29, 0.23, 'X', true, partyBG)
	guiSetFont(name4, font0_Font)
	-- guiSetVisible(partyBG, false)
	guiSetAlpha(partyBG, 1)
	guiLabelSetColor(name1, 255, 255, 255)
	guiLabelSetColor(name2, 255, 255, 255)
	guiLabelSetColor(name3, 255, 255, 255)
	guiLabelSetColor(name4, 255, 255, 255)
end

function createHackPanel()
	HackPanel = guiCreateStaticImage(screenW / 2 - 248, screenH / 2 - 246, 496, 492, 'Data/Hack.png', false)
	Timer = guiCreateLabel(0.71, 0.46, 0.21, 0.07, '20', true, HackPanel)
	guiSetFont(Timer, 'sa-header')
	guiLabelSetColor(Timer, 255, 0, 0)
	guiLabelSetHorizontalAlign(Timer, 'center', false)
	guiLabelSetVerticalAlign(Timer, 'center')
	FirstNumber = guiCreateLabel(0.16, 0.25, 0.13, 0.13, '', true, HackPanel)
	guiSetFont(FirstNumber, 'sa-header')
	guiLabelSetHorizontalAlign(FirstNumber, 'center', false)
	guiLabelSetVerticalAlign(FirstNumber, 'center')
	SecondNumber = guiCreateLabel(0.31, 0.25, 0.11, 0.13, '', true, HackPanel)
	guiSetFont(SecondNumber, 'sa-header')
	guiLabelSetHorizontalAlign(SecondNumber, 'center', false)
	guiLabelSetVerticalAlign(SecondNumber, 'center')
	ThirdNumber = guiCreateLabel(0.45, 0.25, 0.12, 0.13, '', true, HackPanel)
	guiSetFont(ThirdNumber, 'sa-header')
	guiLabelSetHorizontalAlign(ThirdNumber, 'center', false)
	guiLabelSetVerticalAlign(ThirdNumber, 'center')
	One = guiCreateButton(0.07, 0.69, 0.24, 0.23, '', true, HackPanel)
	guiSetAlpha(One, 0.00)
	Two = guiCreateButton(0.38, 0.68, 0.25, 0.26, '', true, HackPanel)
	guiSetAlpha(Two, 0.00)
	Three = guiCreateButton(0.69, 0.66, 0.25, 0.28, '', true, HackPanel)
	guiSetAlpha(Three, 0.00)
	-- guiSetVisible(HackPanel, false)
end

local isforhack = false
local timer = 60
local rights = 0

addEventHandler(
	'onClientGUIClick',
	getResourceRootElement(getThisResource()),
	function(button, state)
		if button == 'left' and state == 'up' then
			if source == One then
				if #guiGetText(FirstNumber) == 0 then
					guiSetText(FirstNumber, '1')
				elseif #guiGetText(SecondNumber) == 0 then
					guiSetText(SecondNumber, '1')
				elseif #guiGetText(ThirdNumber) == 0 then
					guiSetText(ThirdNumber, '1')
					if guiGetText(FirstNumber) == string.sub(randomnum, 1, 1) then
						rights = 1
						guiLabelSetColor(FirstNumber, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber, 255, 0, 0)
					end
					if guiGetText(SecondNumber) == string.sub(randomnum, 2, 2) then
						rights = rights + 1
						guiLabelSetColor(SecondNumber, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber, 255, 0, 0)
					end
					if guiGetText(ThirdNumber) == string.sub(randomnum, 3, 3) then
						rights = rights + 1
						guiLabelSetColor(ThirdNumber, 0, 255, 0)
						if rights == 3 then
							triggerServerEvent('openkondaro2', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber, 255, 0, 0)
					end
				else
					rights = 0
					guiLabelSetColor(FirstNumber, 255, 255, 255)
					guiLabelSetColor(SecondNumber, 255, 255, 255)
					guiLabelSetColor(ThirdNumber, 255, 255, 255)
					guiSetText(FirstNumber, '')
					guiSetText(SecondNumber, '')
					guiSetText(ThirdNumber, '')
					guiSetText(FirstNumber, '1')
				end
			end
			if source == Two then
				if #guiGetText(FirstNumber) == 0 then
					guiSetText(FirstNumber, '2')
				elseif #guiGetText(SecondNumber) == 0 then
					guiSetText(SecondNumber, '2')
				elseif #guiGetText(ThirdNumber) == 0 then
					guiSetText(ThirdNumber, '2')
					if guiGetText(FirstNumber) == string.sub(randomnum, 1, 1) then
						rights = 1
						guiLabelSetColor(FirstNumber, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber, 255, 0, 0)
					end
					if guiGetText(SecondNumber) == string.sub(randomnum, 2, 2) then
						rights = rights + 1

						guiLabelSetColor(SecondNumber, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber, 255, 0, 0)
					end
					if guiGetText(ThirdNumber) == string.sub(randomnum, 3, 3) then
						rights = rights + 1
						guiLabelSetColor(ThirdNumber, 0, 255, 0)
						if rights == 3 then
							triggerServerEvent('openkondaro2', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber, 255, 0, 0)
					end
				else
					rights = 0
					guiLabelSetColor(FirstNumber, 255, 255, 255)
					guiLabelSetColor(SecondNumber, 255, 255, 255)
					guiLabelSetColor(ThirdNumber, 255, 255, 255)
					guiSetText(FirstNumber, '')
					guiSetText(SecondNumber, '')
					guiSetText(ThirdNumber, '')
					guiSetText(FirstNumber, '2')
				end
			end
			if source == Three then
				if #guiGetText(FirstNumber) == 0 then
					guiSetText(FirstNumber, '3')
				elseif #guiGetText(SecondNumber) == 0 then
					guiSetText(SecondNumber, '3')
				elseif #guiGetText(ThirdNumber) == 0 then
					guiSetText(ThirdNumber, '3')
					if guiGetText(FirstNumber) == string.sub(randomnum, 1, 1) then
						rights = 1
						guiLabelSetColor(FirstNumber, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber, 255, 0, 0)
					end
					if guiGetText(SecondNumber) == string.sub(randomnum, 2, 2) then
						rights = rights + 1
						guiLabelSetColor(SecondNumber, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber, 255, 0, 0)
					end
					if guiGetText(ThirdNumber) == string.sub(randomnum, 3, 3) then
						rights = rights + 1
						guiLabelSetColor(ThirdNumber, 0, 255, 0)
						if rights == 3 then
							triggerServerEvent('openkondaro2', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber, 255, 0, 0)
					end
				else
					rights = 0
					guiLabelSetColor(FirstNumber, 255, 255, 255)
					guiLabelSetColor(SecondNumber, 255, 255, 255)
					guiLabelSetColor(ThirdNumber, 255, 255, 255)
					guiSetText(FirstNumber, '')
					guiSetText(SecondNumber, '')
					guiSetText(ThirdNumber, '')
					guiSetText(FirstNumber, '3')
				end
			end
		end
	end
)

local rands = {
	111,
	112,
	113,
	121,
	122,
	123,
	131,
	132,
	133,
	211,
	212,
	213,
	221,
	222,
	223,
	231,
	232,
	233,
	311,
	312,
	313,
	321,
	322,
	323,
	331,
	332,
	333
}
addEvent('goesforhack', true)

addEventHandler(
	'goesforhack',
	localPlayer,
	function()
		-- guiSetVisible(HackPanel, true)
		createHackPanel()
		isforhack = true
		randomnum = tostring(rands[math.random(1, #rands)])

		for i = 1, 61 do
			local timerr =
				setTimer(
				function()
					if isforhack == true then
						guiSetText(Timer, timer)
						if timer == 0 then
							-- guiSetVisible(HackPanel, false)
							destroyElement(HackPanel)
							HackPanel = nil
						end
						timer = timer - 1
					end
				end,
				i * 1000,
				1
			)
		end
	end
)

addEvent('ShowPartyPanel', true)
addEventHandler(
	'ShowPartyPanel',
	localPlayer,
	function(thePlayer, p1, p2, p3, p4)
		p1 = p1 or 'No-One'
		p2 = p2 or 'No-One'
		p3 = p3 or 'No-One'
		p4 = p4 or 'No-One'

		-- guiSetVisible(partyBG, true)
		createPartyPanel()
		guiSetText(name1, p1)
		guiSetText(name2, p2)
		guiSetText(name3, p3)
		guiSetText(name4, p4)
	end
)

-- addEvent("ShowPartyPanel2",true)
-- addEventHandler("ShowPartyPanel2",localPlayer,function(thePlayer,i1,i2,i3,i4)
-- i1 = i1 or "ID"
-- i2 = i2 or "ID"
-- i3 = i3 or "ID"
-- i4 = i4 or "ID"

-- guiSetVisible (partyBG, true)
-- guiSetText(id1,i1)
-- guiSetText(id2,i2)
-- guiSetText(id3,i3)
-- guiSetText(id4,i4)
-- end)

addEvent('HidePartyPanel2', true)
addEventHandler(
	'HidePartyPanel2',
	localPlayer,
	function()
		-- guiSetVisible(partyBG, false)
		destroyElement(partyBG)
		partyBG = nil
	end
)

addEvent('HidePartyPanel', true)
addEventHandler(
	'HidePartyPanel',
	localPlayer,
	function()
		-- guiSetVisible(partyBG, false)
		destroyElement(partyBG)
		partyBG = nil
	end
)

local guard = createPed(163, 325.580078125 ,168.5 ,1095.6328125)
setElementInterior(guard, 3)
setElementDimension(guard, 0)
setElementRotation(guard, 0, 0, 354)
setElementFrozen(guard, true)

function cancelPedDamage()
	cancelEvent()
end
addEventHandler('onClientPedDamage', guard, cancelPedDamage)
setPedAnimation(guard, 'DEALER', 'DEALER_IDLE', -1, true, false, false, true)


local firstgate = createObject(1965, 326.39, 168.39, 1095.7, 0, 0, 270)
setElementDimension(firstgate, 0)
setElementInterior(firstgate, 3)
setElementFrozen(firstgate, true)
setElementCollisionsEnabled(firstgate, true)

local firstgate2 = createObject(1965, 324.1 ,163.64 ,1101.4, 0, 0, 0)
setElementDimension(firstgate2, 0)
setElementInterior(firstgate2, 3)
setElementFrozen(firstgate2, true)
setElementCollisionsEnabled(firstgate2, true)

local firstgate6 = createObject(1965, 327.5 ,181.5 ,1101.4, 0, 0, 90)
setElementInterior(firstgate6, 3)
setElementFrozen(firstgate6, true)
setElementCollisionsEnabled(firstgate6, true)

addEvent('showdel', true)
addEventHandler(
	'showdel',
	localPlayer,
	function(x, y, z)
	end
)
addEvent('playBombSound', true)

addEventHandler(
	'playBombSound',
	root,
	function()
		local ttt = playSound3D('Data/timebomb.mp3', 324.1 ,163.64 ,1101.4)
		setElementDimension(ttt, 0)
		setSoundMaxDistance(ttt, 20)

		local bombObject = createObject(1654, 324.1 ,163.64 ,1101.4)
		setElementInterior(bombObject, 3)
		setElementDimension(bombObject, 0)
		setElementRotation(bombObject, 0, 0, 90)
		setTimer(
			function()
				createExplosion(324.1 ,163.64 ,1101.4, 0, false)
				destroyElement(firstgate2)
				destroyElement(bombObject)
			end,
			3200,
			1
		)
	end
)

local minigun
local minigun2

addEvent('startFireMinigun', true)
addEventHandler(
	'startFireMinigun',
	localPlayer,
	function()
		x, y, z = 282.5 ,172.8 ,1101.8
		minigun = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun, 99999)
		setWeaponState(minigun, 'firing')
		setWeaponProperty(minigun, 'fire_rotation', 360, 0, 0)
		setElementDimension(minigun, 0)
		setElementInterior(minigun, 3)
		setElementRotation(minigun, 0, 0, 360)
		x, y, z = 282.5 ,178.7 ,1101.8
		minigun2 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun2, 99999)
		setWeaponState(minigun2, 'firing')
		setWeaponProperty(minigun2, 'fire_rotation', 180, 0, 0)
		setElementDimension(minigun2, 0)
		setElementInterior(minigun2, 3)
		setElementRotation(minigun2, 0, 0, 360)
		x, y, z = 323.5 ,187.2 ,1101.8
		minigun3 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun3, 99999)
		setWeaponState(minigun3, 'firing')
		setWeaponProperty(minigun3, 'fire_rotation', 360, 0, 0)
		setElementDimension(minigun3, 0)
		setElementInterior(minigun3, 3)
		setElementRotation(minigun3, 0, 0, 360)
		x, y, z = 336 ,192.9 ,1101.8
		minigun4 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun4, 99999)
		setWeaponState(minigun4, 'firing')
		setWeaponProperty(minigun4, 'fire_rotation', 180, 0, 0)
		setElementDimension(minigun4, 0)
		setElementInterior(minigun4, 3)
		setElementRotation(minigun4, 0, 0, 180)
		x, y, z = 323.5 ,190.1 ,1101.8
		minigun5 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun5, 99999)
		setWeaponState(minigun5, 'firing')
		setWeaponProperty(minigun5, 'fire_rotation', 360, 0, 0)
		setElementDimension(minigun5, 0)
		setElementInterior(minigun5, 3)
		setElementRotation(minigun5, 0, 0, 360)
		x, y, z = 336 ,189.5 ,1101.8
		minigun6 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun6, 99999)
		setWeaponState(minigun6, 'firing')
		setWeaponProperty(minigun6, 'fire_rotation', 180, 0, 0)
		setElementDimension(minigun6, 0)
		setElementInterior(minigun6, 3)
		setElementRotation(minigun6, 0, 0, 180)
		x, y, z = 328.5 ,172.6 ,1101.8
		minigun7 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun7, 99999)
		setWeaponState(minigun7, 'firing')
		setWeaponProperty(minigun7, 'fire_rotation', 180, 0, 0)
		setElementDimension(minigun7, 0)
		setElementInterior(minigun7, 3)
		setElementRotation(minigun7, 0, 0, 180)
		x, y, z = 328.7 ,178.4 ,1101.8
		minigun8 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun8, 99999)
		setWeaponState(minigun8, 'firing')
		setWeaponProperty(minigun8, 'fire_rotation', 0, 0, 180)
		setElementDimension(minigun8, 0)
		setElementInterior(minigun8, 3)
		setElementRotation(minigun8, 0, 0, 180)
		x, y, z = 317.7 ,188.9 ,1101.4
		minigun9 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun9, 99999)
		setWeaponState(minigun9, 'firing')
		setWeaponProperty(minigun9, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun9, 0)
		setElementInterior(minigun9, 3)
		setElementRotation(minigun9, 0, 0, 270)
		x, y, z = -2.6, -220.10001, 9994.25
		minigun10 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun10, 99999)
		setWeaponState(minigun10, 'firing')
		setWeaponProperty(minigun10, 'fire_rotation', 90, 0, 0)
		setElementDimension(minigun10, 0)
		setElementInterior(minigun10, 4)
		setElementRotation(minigun10, 0, 0, 180)
		x, y, z = -7.26953, -227.2998, 9994.25
		minigun11 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun11, 99999)
		setWeaponState(minigun11, 'firing')
		setWeaponProperty(minigun11, 'fire_rotation', 180, 0, 0)
		setElementDimension(minigun11, 0)
		setElementInterior(minigun11, 4)
		setElementRotation(minigun11, 0, 0, 90)
		x, y, z = -6.90039, -226.86035, 9994.25
		minigun12 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun12, 99999)
		setWeaponState(minigun12, 'firing')
		setWeaponProperty(minigun12, 'fire_rotation', 0, 0, 0)
		setElementDimension(minigun12, 0)
		setElementInterior(minigun12, 4)
		setElementRotation(minigun12, 0, 0, 180)
		x, y, z = -19, -226.86035, 9994.25
		minigun13 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun13, 99999)
		setWeaponState(minigun13, 'firing')
		setWeaponProperty(minigun13, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun13, 0)
		setElementInterior(minigun13, 4)
		setElementRotation(minigun13, 0, 0, 0)
		x, y, z = -3.5, -220.67999, 9993.2002
		minigun14 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun14, 99999)
		setWeaponState(minigun14, 'firing')
		setWeaponProperty(minigun14, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun14, 0)
		setElementInterior(minigun14, 4)
		setElementRotation(minigun14, 0, 0, 90)
		x, y, z = -23.5, -220.10001, 9994.25
		minigun15 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun15, 99999)
		setWeaponState(minigun15, 'firing')
		setWeaponProperty(minigun15, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun15, 0)
		setElementInterior(minigun15, 4)
		setElementRotation(minigun15, 0, 0, 0)
		x, y, z = -7.26953, -212.5, 9994.25
		minigun16 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun16, 99999)
		setWeaponState(minigun16, 'firing')
		setWeaponProperty(minigun16, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun16, 0)
		setElementInterior(minigun16, 4)
		setElementRotation(minigun16, 0, 0, 270)
		x, y, z = -16.6, -230.3, 9994.25
		minigun17 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun17, 99999)
		setWeaponState(minigun17, 'firing')
		setWeaponProperty(minigun17, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun17, 0)
		setElementInterior(minigun17, 4)
		setElementRotation(minigun17, 0, 0, 0)
		x, y, z = -10.2, -254.3, 9994.25
		minigun18 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun18, 99999)
		setWeaponState(minigun18, 'firing')
		setWeaponProperty(minigun18, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun18, 0)
		setElementInterior(minigun18, 4)
		setElementRotation(minigun18, 0, 0, 90)
		x, y, z = -16.6, -247.7, 9994.25
		minigun19 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun19, 99999)
		setWeaponState(minigun19, 'firing')
		setWeaponProperty(minigun19, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun19, 0)
		setElementInterior(minigun19, 4)
		setElementRotation(minigun19, 0, 0, 0)
		x, y, z = -5.6, -247.2, 9993.2002
		minigun20 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun20, 99999)
		setWeaponState(minigun20, 'firing')
		setWeaponProperty(minigun20, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun20, 0)
		setElementInterior(minigun20, 4)
		setElementRotation(minigun20, 0, 0, 270)
		x, y, z = -0.4, -254.3, 9994.25
		minigun21 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun21, 99999)
		setWeaponState(minigun21, 'firing')
		setWeaponProperty(minigun21, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun21, 0)
		setElementInterior(minigun21, 4)
		setElementRotation(minigun21, 0, 0, 90)
		x, y, z = 9.5, -247.2, 9993.2002
		minigun22 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun22, 99999)
		setWeaponState(minigun22, 'firing')
		setWeaponProperty(minigun22, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun22, 0)
		setElementInterior(minigun22, 4)
		setElementRotation(minigun22, 0, 0, 270)
		x, y, z = -9.54, -239.39999, 9993.2002
		minigun23 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun23, 99999)
		setWeaponState(minigun23, 'firing')
		setWeaponProperty(minigun23, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun23, 0)
		setElementInterior(minigun23, 4)
		setElementRotation(minigun23, 0, 0, 180)
	end
)

addEvent('stopFireMinigun', true)
addEventHandler(
	'stopFireMinigun',
	localPlayer,
	function()
		setWeaponState(minigun, 'ready')
		setWeaponState(minigun2, 'ready')
		setWeaponState(minigun3, 'ready')
		setWeaponState(minigun4, 'ready')
		setWeaponState(minigun5, 'ready')
		setWeaponState(minigun6, 'ready')
		setWeaponState(minigun7, 'ready')
		setWeaponState(minigun8, 'ready')
		setWeaponState(minigun9, 'ready')
		setWeaponState(minigun10, 'ready')
		setWeaponState(minigun11, 'ready')
		setWeaponState(minigun12, 'ready')
		setWeaponState(minigun13, 'ready')
		setWeaponState(minigun14, 'ready')
		setWeaponState(minigun15, 'ready')
		setWeaponState(minigun16, 'ready')
		setWeaponState(minigun17, 'ready')
		setWeaponState(minigun18, 'ready')
		setWeaponState(minigun19, 'ready')
		setWeaponState(minigun20, 'ready')
		setWeaponState(minigun21, 'ready')
		setWeaponState(minigun22, 'ready')
		setWeaponState(minigun23, 'ready')
	end
)

addEvent('hackedone', true)
addEventHandler(
	'hackedone',
	root,
	function()
		 --guiSetVisible(HackPanel2, false)
		destroyElement(HackPanel2)
		HackPanel2 = nil
		isforhack = false
		local rasdsaxzc = playSound3D('Data/open1.mp3', 326.39, 168.39, 1095.7)
		setElementDimension(rasdsaxzc, 0)
		setSoundMaxDistance(rasdsaxzc, 20)

		moveObject(firstgate, 5000, 326.39, 168.39, 1091.7)
		setTimer(
			function()
				moveObject(firstgate, 5000, 326.39, 168.39, 1095.7)
			end,
			20000,
			1
		)
	end
)

function createHackPanel2()
	HackPanel2 = guiCreateStaticImage(screenW / 2 - 248, screenH / 2 - 246, 496, 492, 'Data/Hack.png', false)

	Timer2 = guiCreateLabel(0.71, 0.46, 0.21, 0.07, '20', true, HackPanel2)
	guiSetFont(Timer2, 'sa-header')
	guiLabelSetColor(Timer2, 255, 0, 0)
	guiLabelSetHorizontalAlign(Timer2, 'center', false)
	guiLabelSetVerticalAlign(Timer2, 'center')
	FirstNumber2 = guiCreateLabel(0.16, 0.25, 0.13, 0.13, '', true, HackPanel2)
	guiSetFont(FirstNumber2, 'sa-header')
	guiLabelSetHorizontalAlign(FirstNumber2, 'center', false)
	guiLabelSetVerticalAlign(FirstNumber2, 'center')
	SecondNumber2 = guiCreateLabel(0.31, 0.25, 0.11, 0.13, '', true, HackPanel2)
	guiSetFont(SecondNumber2, 'sa-header')
	guiLabelSetHorizontalAlign(SecondNumber2, 'center', false)
	guiLabelSetVerticalAlign(SecondNumber2, 'center')
	ThirdNumber2 = guiCreateLabel(0.45, 0.25, 0.12, 0.13, '', true, HackPanel2)
	guiSetFont(ThirdNumber2, 'sa-header')
	guiLabelSetHorizontalAlign(ThirdNumber2, 'center', false)
	guiLabelSetVerticalAlign(ThirdNumber2, 'center')
	One2 = guiCreateButton(0.07, 0.69, 0.24, 0.23, '', true, HackPanel2)
	guiSetAlpha(One2, 0.00)
	Two2 = guiCreateButton(0.38, 0.68, 0.25, 0.26, '', true, HackPanel2)
	guiSetAlpha(Two2, 0.00)
	Three2 = guiCreateButton(0.69, 0.66, 0.25, 0.28, '', true, HackPanel2)
	guiSetAlpha(Three2, 0.00)
	-- guiSetVisible(HackPanel2, false)
end

local isforhack2 = false
local Timer3 = 60
local rights2 = 0

addEventHandler(
	'onClientGUIClick',
	getResourceRootElement(getThisResource()),
	function(button, state)
		if button == 'left' and state == 'up' then
			if source == One2 then
				if #guiGetText(FirstNumber2) == 0 then
					guiSetText(FirstNumber2, '1')
				elseif #guiGetText(SecondNumber2) == 0 then
					guiSetText(SecondNumber2, '1')
				elseif #guiGetText(ThirdNumber2) == 0 then
					guiSetText(ThirdNumber2, '1')
					if guiGetText(FirstNumber2) == string.sub(randomnum2, 1, 1) then
						rights2 = 1
						guiLabelSetColor(FirstNumber2, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber2, 255, 0, 0)
					end
					if guiGetText(SecondNumber2) == string.sub(randomnum2, 2, 2) then
						rights2 = rights2 + 1
						guiLabelSetColor(SecondNumber2, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber2, 255, 0, 0)
					end
					if guiGetText(ThirdNumber2) == string.sub(randomnum2, 3, 3) then
						rights2 = rights2 + 1
						guiLabelSetColor(ThirdNumber2, 0, 255, 0)
						if rights2 == 3 then
							triggerServerEvent('openkondaro', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber2, 255, 0, 0)
					end
				else
					rights2 = 0
					guiLabelSetColor(FirstNumber2, 255, 255, 255)
					guiLabelSetColor(SecondNumber2, 255, 255, 255)
					guiLabelSetColor(ThirdNumber2, 255, 255, 255)
					guiSetText(FirstNumber2, '')
					guiSetText(SecondNumber2, '')
					guiSetText(ThirdNumber2, '')
					guiSetText(FirstNumber2, '1')
				end
			end
			if source == Two2 then
				if #guiGetText(FirstNumber2) == 0 then
					guiSetText(FirstNumber2, '2')
				elseif #guiGetText(SecondNumber2) == 0 then
					guiSetText(SecondNumber2, '2')
				elseif #guiGetText(ThirdNumber2) == 0 then
					guiSetText(ThirdNumber2, '2')
					if guiGetText(FirstNumber2) == string.sub(randomnum2, 1, 1) then
						rights2 = 1
						guiLabelSetColor(FirstNumber2, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber2, 255, 0, 0)
					end
					if guiGetText(SecondNumber2) == string.sub(randomnum2, 2, 2) then
						rights2 = rights2 + 1

						guiLabelSetColor(SecondNumber2, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber2, 255, 0, 0)
					end
					if guiGetText(ThirdNumber2) == string.sub(randomnum2, 3, 3) then
						rights2 = rights2 + 1
						guiLabelSetColor(ThirdNumber2, 0, 255, 0)
						if rights2 == 3 then
							triggerServerEvent('openkondaro', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber2, 255, 0, 0)
					end
				else
					rights2 = 0
					guiLabelSetColor(FirstNumber2, 255, 255, 255)
					guiLabelSetColor(SecondNumber2, 255, 255, 255)
					guiLabelSetColor(ThirdNumber2, 255, 255, 255)
					guiSetText(FirstNumber2, '')
					guiSetText(SecondNumber2, '')
					guiSetText(ThirdNumber2, '')
					guiSetText(FirstNumber2, '2')
				end
			end
			if source == Three2 then
				if #guiGetText(FirstNumber2) == 0 then
					guiSetText(FirstNumber2, '3')
				elseif #guiGetText(SecondNumber2) == 0 then
					guiSetText(SecondNumber2, '3')
				elseif #guiGetText(ThirdNumber2) == 0 then
					guiSetText(ThirdNumber2, '3')
					if guiGetText(FirstNumber2) == string.sub(randomnum2, 1, 1) then
						rights2 = 1
						guiLabelSetColor(FirstNumber2, 0, 255, 0)
					else
						guiLabelSetColor(FirstNumber2, 255, 0, 0)
					end
					if guiGetText(SecondNumber2) == string.sub(randomnum2, 2, 2) then
						rights2 = rights2 + 1
						guiLabelSetColor(SecondNumber2, 0, 255, 0)
					else
						guiLabelSetColor(SecondNumber2, 255, 0, 0)
					end
					if guiGetText(ThirdNumber2) == string.sub(randomnum2, 3, 3) then
						rights2 = rights2 + 1
						guiLabelSetColor(ThirdNumber2, 0, 255, 0)
						if rights2 == 3 then
							triggerServerEvent('openkondaro', root, localPlayer)
						end
					else
						guiLabelSetColor(ThirdNumber2, 255, 0, 0)
					end
				else
					rights2 = 0
					guiLabelSetColor(FirstNumber2, 255, 255, 255)
					guiLabelSetColor(SecondNumber2, 255, 255, 255)
					guiLabelSetColor(ThirdNumber2, 255, 255, 255)
					guiSetText(FirstNumber2, '')
					guiSetText(SecondNumber2, '')
					guiSetText(ThirdNumber2, '')
					guiSetText(FirstNumber2, '3')
				end
			end
		end
	end
)

local rands2 = {
	111,
	112,
	113,
	121,
	122,
	123,
	131,
	132,
	133,
	211,
	212,
	213,
	221,
	222,
	223,
	231,
	232,
	233,
	311,
	312,
	313,
	321,
	322,
	323,
	331,
	332,
	333
}
addEvent('goesforhack2', true)

addEventHandler(
	'goesforhack2',
	localPlayer,
	function()
		-- guiSetVisible(HackPanel2, true)
		createHackPanel2()
		isforhack2 = true
		randomnum2 = tostring(rands2[math.random(1, #rands2)])
		for i = 1, 61 do
			local Timer3r =
				setTimer(
				function()
					if isforhack2 == true then
					--	guiSetText(Timer2, Timer3)
						if Timer3 == 0 then
							-- guiSetVisible(HackPanel2, false)
							destroyElement(HackPanel2)
							HackPanel2 = nil
						end
						Timer3 = Timer3 - 1
					end
				end,
				i * 1000,
				1
			)
		end
	end
)

addEvent('robstarted', true)

addEventHandler(
	'robstarted',
	localPlayer,
	function()
		uSound = playSound3D('Data/Alarm.mp3', 327.0546875 ,169.07421875 ,1095.6328125, true)
		setSoundMaxDistance(uSound, 100)
		setElementInterior(uSound, 3)
		setPedAnimation(guard, 'shop', 'shp_rob_handsup', -1, true, false, false, true)
		--setPedAnimation(bankped, 'shop', 'shp_rob_handsup', -1, true, false, false, true)
	end
)

addEvent('playBombSound2', true)
addEventHandler(
	'playBombSound2',
	root,
	function()
		local ttttt = playSound3D('Data/open1.mp3', 327.5 ,181.5 ,1101.4)
		setElementDimension(ttttt, 0)
		setSoundMaxDistance(ttttt, 20)
		-- guiSetVisible(HackPanel, false)
		--destroyElement(HackPanel)
		HackPanel = nil
		isforhack = false
		moveObject(firstgate6, 5000, 327.5 ,181.5 ,1097.4)

		setTimer(
			function()
				moveObject(firstgate6, 5000, 327.5 ,181.5 ,1101.4)
			end,
			10000,
			1
		)
	end
)

addEvent('destroysoundcar', true)
addEventHandler(
	'destroysoundcar',
	root,
	function()
		destroyElement(minigun)
		destroyElement(minigun2)
		destroyElement(minigun3)
		destroyElement(minigun4)
		destroyElement(minigun5)
		destroyElement(minigun6)
		destroyElement(minigun7)
		destroyElement(minigun8)
		destroyElement(minigun9)
		destroyElement(minigun10)
		destroyElement(minigun11)
		destroyElement(minigun12)
		destroyElement(minigun13)
		destroyElement(minigun14)
		destroyElement(minigun15)
		destroyElement(minigun16)
		destroyElement(minigun17)
		destroyElement(minigun18)
		destroyElement(minigun19)
		destroyElement(minigun20)
		destroyElement(minigun21)
		destroyElement(minigun22)
		destroyElement(minigun23)
		stopSound(uSound)
		uSound = nil
		stopSound(alarmRob)
		alarmRob = nil
	end
)
PlaySounds = {}
addEvent("Rob:PlaySound:Rob",true)
addEventHandler("Rob:PlaySound:Rob",root,function(Player,soundPath)
    if Player == getLocalPlayer() then 
        PlaySounds[soundPath] = playSound("Data/"..soundPath)
    end
end)
addEvent("Rob:StopSound:Rob",true)
addEventHandler("Rob:StopSound:Rob",root,function(Player,soundPath)
    if Player == getLocalPlayer() then 
        stopSound(PlaySounds[soundPath])
    end
end)