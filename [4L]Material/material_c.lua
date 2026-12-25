---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------
------------------------------------------------------

addEventHandler('onClientResourceStart',resourceRoot,function () 
engineReplaceCOL(engineLoadCOL("232.col"),10140)
engineReplaceModel(engineLoadDFF("232.dff",0),10140) 
engineSetModelLODDistance(10140,300)
end)

txd = engineLoadTXD ( "Parachute.txd" )
engineImportTXD ( txd, 2903 )
col = engineLoadCOL ( "Parachute.col" )
engineReplaceCOL ( col, 2903 )
dff = engineLoadDFF ( "Parachute.dff", 0 )
engineReplaceModel ( dff, 2903,true )
engineSetModelLODDistance(2903, 300)

------------------------------------------------------

local screenW, screenH = guiGetScreenSize()
panelhack = guiCreateStaticImage((screenW - 550) / 2, (screenH - 600) / 2, 520, 620, "img/Background.png", false)
garage = guiCreateButton(132, 274, 240, 60, "", false, panelhack)
guiSetProperty(garage, "HoverTextColour", "FFFE0000" )
closebut = guiCreateButton(132, 370, 240, 60, "", false, panelhack)
guiSetProperty(closebut, "HoverTextColour", "FFFE0000" )

guiSetVisible(panelhack, false)

guiSetAlpha(garage, 0)
guiSetAlpha(closebut, 0)
-- Vaghti Raft Too Maker Panel Biad
addEvent("BiadPanelHack",true)
addEventHandler("BiadPanelHack",getLocalPlayer(),function(player)

guiSetVisible(panelhack, true)
showCursor(true)
  

end )

-- Click Kard Chikar Kone
addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == garage then
		triggerServerEvent("HackKon", getLocalPlayer(),getLocalPlayer())
		guiSetVisible(panelhack, false)
        showCursor(false)		 
    elseif source == closebut then
        guiSetVisible(panelhack, false)
        showCursor(false)
	end
end
)

------------------------------------------------------
--[[
addEvent('startFireMinigun', true)
addEventHandler(
	'startFireMinigun',
	localPlayer,
	function()
		x, y, z = -2251.9000488281 ,2035.5000244141 ,9.3
		minigun = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun, 99999)
		setWeaponState(minigun, 'firing')
		setWeaponProperty(minigun, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun, 0)
		setElementInterior(minigun, 0)
		setElementRotation(minigun, 0, 0, 270)
		x, y, z = -2251.9000488281 ,2035.5000244141 ,8.3
		minigun2 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun2, 99999)
		setWeaponState(minigun2, 'firing')
		setWeaponProperty(minigun2, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun2, 0)
		setElementInterior(minigun2, 0)
		setElementRotation(minigun2, 0, 0, 270)
		x, y, z = -2252.3000488281 ,2035.5000244141 ,9.3
		minigun3 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun3, 99999)
		setWeaponState(minigun3, 'firing')
		setWeaponProperty(minigun3, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun3, 0)
		setElementInterior(minigun3, 0)
		setElementRotation(minigun3, 0, 0, 270)
		x, y, z = -2252.3000488281 ,2035.5000244141 ,8.3
		minigun4 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun4, 99999)
		setWeaponState(minigun4, 'firing')
		setWeaponProperty(minigun4, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun4, 0)
		setElementInterior(minigun4, 0)
		setElementRotation(minigun4, 0, 0, 270)
		x, y, z = -2252.7000488281 ,2035.5000244141 ,9.3
		minigun5 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun5, 99999)
		setWeaponState(minigun5, 'firing')
		setWeaponProperty(minigun5, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun5, 0)
		setElementInterior(minigun5, 0)
		setElementRotation(minigun5, 0, 0, 270)
		x, y, z = -2252.7000488281 ,2035.5000244141 ,8.3
		minigun6 = createWeapon('minigun', x, y, z)
		setWeaponClipAmmo(minigun6, 99999)
		setWeaponState(minigun6, 'firing')
		setWeaponProperty(minigun6, 'fire_rotation', 270, 0, 0)
		setElementDimension(minigun6, 0)
		setElementInterior(minigun6, 0)
		setElementRotation(minigun6, 0, 0, 270)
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
	end
)

addEvent('destroyminigun', true)
addEventHandler(
	'destroyminigun',
	root,
	function()
		destroyElement(minigun)
		destroyElement(minigun2)
		destroyElement(minigun3)
		destroyElement(minigun4)
		destroyElement(minigun5)
		destroyElement(minigun6)
	end
)]]

------------------------------------------------------

local screenW, screenH = guiGetScreenSize()
panelputmat = guiCreateStaticImage((screenW - 550) / 2, (screenH - 600) / 2, 520, 620, "img/PanelPutMat.png", false)
putmat = guiCreateButton(154, 342, 205, 50, "", false, panelputmat)
guiSetProperty(putmat, "HoverTextColour", "FFFE0000" )
closebut1 = guiCreateButton(154, 428, 205, 52, "", false, panelputmat)
guiSetProperty(closebut1, "HoverTextColour", "FFFE0000" )

guiSetVisible(panelputmat, false)

guiSetAlpha(putmat, 0)
guiSetAlpha(closebut1, 0)


-- Vaghti CMD Zad Panel Biad
addEvent("BiadPanelPutMat",true)
addEventHandler("BiadPanelPutMat",getLocalPlayer(),function(player)

guiSetVisible(panelputmat, true)
showCursor(true)
  

end )

-- Click Kard Chikar Kone
addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == putmat then
		 triggerServerEvent("PutKon", getLocalPlayer(),getLocalPlayer())
		guiSetVisible(panelputmat, false)
        showCursor(false)
    elseif source == closebut1 then
          guiSetVisible(panelputmat, false)
          showCursor(false)
	end
end
)

------------------------------------------------------



function HackDoor(root)
	if ( root == getLocalPlayer() ) then
		--playSound("HackDoor.mp3",false)
		playSound3D("HackDoor.mp3",-2242.4899902344,2032.3327636719,2, false)
	end
end
addEvent("HackDoor",true)
addEventHandler("HackDoor", root, HackDoor)

function C4(root)
	if ( root == getLocalPlayer() ) then
		--playSound("C4.mp3",false)
		playSound3D("C4.mp3",-2241.8564453205,2030.5654296875,11.27032030926, false)
	end
end
addEvent("C4",true)
addEventHandler("C4", root, C4)

SpawnKeshtiLoc = {
	{-2303,2030,7.19}, -- Jazire SF
	{-2303,1880,7.19}, -- Jazire SF
	{-2303,1750,7.19}, -- Jazire SF
	{685,527,7.19}, -- Madan
	{2103,500,7.19}, -- 4Rah LV
	{2926,427,7.19}, -- Rosta 2 Biz
}

addEvent("addBedeEtelaatKeshti",true)
addEventHandler("addBedeEtelaatKeshti",root,function(p,KodomLoc)
	if KodomLoc == 1 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	elseif KodomLoc == 2 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	elseif KodomLoc == 3 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	elseif KodomLoc == 4 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	elseif KodomLoc == 5 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	elseif KodomLoc == 6 then
		x,y,z = SpawnKeshtiLoc[KodomLoc][1],SpawnKeshtiLoc[KodomLoc][2],SpawnKeshtiLoc[KodomLoc][3]
		Zone = createColCuboid(x-100,y-100,z-20,200,200,100)
		function onRocketEnter(theElement)
			local Vehicle = getPedOccupiedVehicle(theElement)
			if getElementModel(Vehicle) == 487 then
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
				createProjectile(Vehicle,20,x+42.1,y-4.1,z+20,1.0,Vehicle)
			end
		end
		addEventHandler("onClientColShapeHit",Zone,onRocketEnter)
		setTimer( onRocketEnter, math.random( 5000*2, 5000*2 ), 1 )
	end
end)

addEvent("NoorAirDrop",true)
addEventHandler("NoorAirDrop",getRootElement(),function(p,x,y,z)
	effect = createEffect("smoke_flare",x,y,z-100,270,0,90,300)
	setTimer(function()
		destroyElement(effect)
	end,15000,1)
end)

------------------------------------------------------
---------- Code By Thunderking ----------
---------- Thunderking Always Is Here ----------