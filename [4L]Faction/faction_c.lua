localPlayer = getLocalPlayer()
-- Faction /fhelp is now printed directly in chat by faction_s.lua.

lhbg = guiCreateWindow(0.29, 0.17, 0.43, 0.66, "Leader Help", true)
guiWindowSetSizable(lhbg, false)
guiSetAlpha(lhbg, 1.00)
lhelp = guiCreateMemo(0.06, 0.11, 0.88, 0.73, "", true, lhbg)
guiMemoSetReadOnly(lhelp, true)
lhclose = guiCreateButton(0.07, 0.88, 0.09, 0.06, "Close", true, lhbg)
guiSetFont(lhclose, "default-bold-small")
guiSetProperty(lhbg,"Visible","False")

addEvent("showLeaderHelp",true)
addEventHandler("showLeaderHelp",getLocalPlayer(),function(p,l)
	if p == localPlayer then
		guiSetProperty(lhbg,"Visible","True")
		guiSetText(lhelp,l)
		showCursor(true)
	end
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == lhclose then
		guiSetProperty(lhbg,"Visible","False")
		guiSetText(lhelp,"")
		showCursor(false)
	end
end)


vehSound = {}

addEvent("turnOnSirens",true)
addEventHandler("turnOnSirens",getRootElement(),function(veh)
	if vehSound[veh] then
		if isElement(vehSound[veh]) then
			stopSound(vehSound[veh])
		end
		vehSound[veh] = nil
	end
	
	vehSound[veh] = playSound3D("Files/Siren.mp3",0,0,0,true)
	setSoundMaxDistance(vehSound[veh],50)
	setSoundVolume(vehSound[veh],1.00)
	attachElements(vehSound[veh],veh)
	
end)

addEvent("turnOffSirens",true)
addEventHandler("turnOffSirens",getRootElement(),function(veh)
	if vehSound[veh] then
		if isElement(vehSound[veh]) then
			stopSound(vehSound[veh])
		end
		vehSound[veh] = nil
	end
end)


notfSys = exports["[4L]Notification"]
TicketBG = guiCreateWindow(0.24, 0.23, 0.52, 0.54, "Edare Police", true)
guiWindowSetMovable(TicketBG, false)
guiWindowSetSizable(TicketBG, false)
guiSetAlpha(TicketBG, 1.00)

TicketList = guiCreateGridList(0.03, 0.09, 0.24, 0.87, true, TicketBG)
guiGridListAddColumn(TicketList, "Ticket ID", 0.9)
TicketMemo = guiCreateMemo(0.28, 0.09, 0.47, 0.70, "", true, TicketBG)
guiMemoSetReadOnly(TicketMemo, true)
TicketSubmit = guiCreateButton(0.28, 0.87, 0.11, 0.08, "Pardakht", true, TicketBG)
guiSetFont(TicketSubmit, "default-bold-small")
guiSetProperty(TicketSubmit, "NormalTextColour", "FF10B218")
TicketClose = guiCreateButton(0.40, 0.87, 0.11, 0.08, "Close", true, TicketBG)
guiSetFont(TicketClose, "default-bold-small")
guiSetProperty(TicketClose, "NormalTextColour", "FFC10000")

guiSetProperty(TicketBG,"Visible","False")

guiSetInputMode("no_binds_when_editing")

addEvent("showTicketPage",true)
addEventHandler("showTicketPage",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		guiSetProperty(TicketBG,"Visible","True")
		showCursor(true)
		guiGridListClear(TicketList)
		ticketData[thePlayer] = {}
		guiSetText(TicketMemo,"")
	end
end)

addEvent("addTicketToPanel",true)
addEventHandler("addTicketToPanel",getLocalPlayer(),function(thePlayer,ticketID,dbBy,dbTo,dbDate,dbReason,dbStatus,ticketAmount)
	if thePlayer == getLocalPlayer() then
		local theID = guiGridListAddRow(TicketList)
		guiGridListSetItemText(TicketList, theID, 1, ticketID, false, false)
		ticketData[thePlayer][tonumber(ticketID)] = {ticketID,dbBy,dbTo,dbDate,dbReason,dbStatus,ticketAmount}
	end
end)

selectedTicketID = 0

ticketData = {}

function guiGridListGetSelectedItemText ( gridList, column )
    local item = guiGridListGetSelectedItem ( gridList )
    
    if item then
        return guiGridListGetItemText ( gridList, item, column or 1 )
    end

    return false
end

vaziat = {}
vaziat[0] = "Pardakht Nashode"
vaziat[1] = "Pardakht Shode"

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == TicketClose then
		guiSetProperty(TicketBG,"Visible","False")
		showCursor(false)
		guiGridListClear(TicketList)
		selectedTicketID = 0
	elseif source == TicketSubmit then
		if guiGridListGetSelectedItem(TicketList) >= 0 then
			selectedTicketID = guiGridListGetSelectedItemText(TicketList,1)
			if ticketData[getLocalPlayer()][tonumber(selectedTicketID)] then
				if tonumber(ticketData[getLocalPlayer()][tonumber(selectedTicketID)][6]) == 0 then
					triggerServerEvent("submitThisTicket",getLocalPlayer(),getLocalPlayer(),ticketData[getLocalPlayer()][tonumber(selectedTicketID)][1],tonumber(ticketData[getLocalPlayer()][tonumber(selectedTicketID)][7]))
				else
					notfSys:addNotification("In Jarime Az Ghabl Pardakht Shode!","error")
				end
			end
		else
			notfSys:addNotification("Lotfan Yeki Az Jarime Hatoon ro Entekhab Namaeid!","error")
		end
	elseif source == TicketList then
		if guiGridListGetSelectedItem(TicketList) >= 0 then
			selectedTicketID = guiGridListGetSelectedItemText(TicketList,1)
			if ticketData[getLocalPlayer()][tonumber(selectedTicketID)] then
				guiSetText(TicketMemo,"Shomare Jarime: "..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][1].."\nMablagh: $"..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][7].."\nTavasote: "..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][2].."\nBaraye: "..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][3].."\nTarikh: "..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][4].."\nDalil: "..ticketData[getLocalPlayer()][tonumber(selectedTicketID)][5].."\nVaziat: "..vaziat[tonumber(ticketData[getLocalPlayer()][tonumber(selectedTicketID)][6])].."")
			end
		end
	end
end)


findBG = guiCreateWindow(0.405, 0.785, 0.22, 0.125, "Find", true)
guiWindowSetSizable(findBG, false)

findVaziat = guiCreateLabel(0.07, 0.27, 0.86, 0.25, "Vaziat:", true, findBG)
guiSetFont(findVaziat, "default-bold-small")
findFasele = guiCreateLabel(0.07, 0.57, 0.86, 0.25, "Fasele:", true, findBG)
guiSetFont(findFasele, "default-bold-small")

guiSetProperty(findBG,"Visible","False")


addEvent("ejectPlayerFromVeh",true)
addEventHandler("ejectPlayerFromVeh",getRootElement(),function(player)
	setPedControlState(player,"enter_exit",true)
end)

realnames = {
	[402] = "Porsche" ,[411] = "Progen T20",[587] = "Genesis Coupe",[503] = "Ford",[502] = "Benz SLR",[494] = "Chevrolet Corvette",[491] = "Fenyr",[562] = "Nissan GTR",[602] = "Bugatti Veyron"
	,[475] = "Chevrolet Camaro",[580] = "Benz S500",[579] = "Hummer New",[559] = "BMW i8",[589] = "Ferrari",[541] = "Lamborghini Aventador",[529] = "Benz AMG CLS63",[490] = "Chevrolet FBI"
	,[415] = "Aston Martin Vantage S",[496] = "Toyota GT86",[479] = "Volvo",[522] = "Peggasi",[517] = "Aguera",[516] = "Rolls Royce Phantom",[551] = "Benz G Class",[421] = "Cadilac Eldorado",[466] = "Cadilac"
	,[500] = "Jeep",[561] = "Peykan",[575] = "Cadilac Eldorado 2Door",[527] = "SLR",[405] = "206",[402] = "Porsche",[554] = "Ford F150",[459] = "Mini Van"
	,[482] = "Van",[468] = "Sanchez",[436] = "Audi",[585] = "BMW M5",[547] = "Peugeot 405",[506] = "Mustang GT",[419] = "Peugeot 206",[445] = "Pride 131" ,[555] = "Lambor"
	,[412] = "Chalenger" , [542] = "Hummer" ,[526] = "Benz" ,[439] = "BMW 2005", [429] = "Benz AMG", [581] = "BF-400" , [451] = "Coverret" , [426] = "Shadow ST",
	[434] = "BMW i8", [516] = "BMW", [558] = "Astonmartin", [404] = "Peykan", [543] = "Peykan Vanet", [467] = "Pars" ,[462] = "Motor I", [510] = "Bike III",
	[481] = "Bike II", [509] = "Bike I" ,[600] = "Bmw M3"
}

function getCarNameByModel(model)
if realnames[tonumber(model)] then
return realnames[tonumber(model)]
else
return getVehicleNameFromModel ( model )
end
end

mtarget = false

addEvent("syncFindTarget",true)
addEventHandler("syncFindTarget",getLocalPlayer(),function(p,t)
	mtarget = t
	guiSetProperty(findBG,"Visible","True")
end)

addEvent("offFindTarget",true)
addEventHandler("offFindTarget",getLocalPlayer(),function(p)
	mtarget = false
	guiSetProperty(findBG,"Visible","False")
end)

addEventHandler("onClientRender",root,function()
	if mtarget then
		if getPedOccupiedVehicle(mtarget) then
			guiSetText(findVaziat,"Vaziat: Dar Khodro "..getCarNameByModel(getElementModel(getPedOccupiedVehicle(mtarget))))
		else
			guiSetText(findVaziat,"Vaziat: Piade")
		end
		
		if getElementInterior(mtarget) == 0 then
			guiSetText(findFasele,"Fasele: "..math.floor(getDistanceBetweenPoints3D(Vector3(getElementPosition(getLocalPlayer())),Vector3(getElementPosition(mtarget)))))
		else
			guiSetText(findFasele,"Fasele: Target Dar Interior Ast!")
		
		end
	end
end)




local screenW, screenH = guiGetScreenSize()

inwash = false
washScale = 0
addEventHandler("onClientRender", root,function()
	if inwash == true then
		dxDrawRectangle(screenW * 0.3728, screenH * 0.3568, screenW * 0.4684, screenH * 0.0990, tocolor(255, 255, 255, 255), false)
		dxDrawRectangle(screenW * 0.3728, screenH * 0.3568, screenW * washScale, screenH * 0.0990, tocolor(0, 255, 0, 255), false)
	end
end)
-- 0.4684
addEvent("syncWashingMode",true)
addEvent("syncWashScaling",true)

addEventHandler("syncWashingMode",getLocalPlayer(),function(mode)
	inwash = mode
end)

addEventHandler("syncWashScaling",getLocalPlayer(),function(p,m,v)
	if washScale >= 0.4684 then
		washScale = 0.4684
		triggerServerEvent("tryWashVehByFireman",getLocalPlayer(),getLocalPlayer(),v)
		washScale = 0
	else
		washScale = m
	end
end)



bindKey("F10","down",function()		
	if getElementData(getLocalPlayer(),"loggedIn") == true then
		triggerServerEvent("showFactionPanel",getLocalPlayer(),getLocalPlayer())
	end
end)

-- Department
DpBg = guiCreateStaticImage(0.19, 0.17, 0.63, 0.65, "Files/Police.png", true)
WantedsScroll = guiCreateScrollPane(0.09, 0.22, 0.24, 0.64, true, DpBg)
WantedsLabel = guiCreateLabel(0.00, 0.00, 1.00, 9.63, "", true, WantedsScroll)

if screenW <= 1024 and screenH <= 768 then
DpFont = guiCreateFont("Files/Font.ttf", 9)
else
DpFont = guiCreateFont("Files/Font.ttf", 13)
end

guiSetFont(WantedsLabel, DpFont)
guiSetVisible(DpBg,false)


addEvent("showmyfactionpage",true)
addEventHandler("showmyfactionpage",getLocalPlayer(),function(p,id)
	if id == 1 or id == 2 or id == 3 then
		if guiGetVisible(DpBg) == false then
			guiSetVisible(DpBg,true)
			showCursor(true)
			triggerServerEvent("loadWanteds",getLocalPlayer(),getLocalPlayer())
		else
			guiSetVisible(DpBg,false)
			showCursor(false)
		end
	end
end)

addEvent("setupWanteds",true)
addEventHandler("setupWanteds",getLocalPlayer(),function(p,strings)
	guiSetText(WantedsLabel,strings)
end)	


-- taslim

taslimbtn = guiCreateButton(0.43, 0.34, 0.09, 0.04, "Taslim", true)
closeBtn = guiCreateButton(0.43, 0.38, 0.09, 0.04, "Bastan", true)

guiSetFont(taslimbtn, "default-bold-small")
guiSetProperty(taslimbtn, "NormalTextColour", "FF00FF00")
guiSetFont(closeBtn, "default-bold-small")
guiSetProperty(closeBtn, "NormalTextColour", "FFFE0000")

guiSetVisible(taslimbtn,false)
guiSetVisible(closeBtn,false)

addEvent("bebandTaslimPage",true)
addEventHandler("bebandTaslimPage",getLocalPlayer(),function(player)
	guiSetVisible(taslimbtn,false)
	guiSetVisible(closeBtn,false)
end)

spamtimer = nil

addEvent("showtaslimpage",true)
addEventHandler("showtaslimpage",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		if guiGetVisible(closeBtn) == false then
			if not spamtimer then
				local X,Y = getCursorPosition()
				guiSetPosition(taslimbtn,X,Y,true)
				guiSetVisible(taslimbtn,true)
				local NX,NY = guiGetPosition(taslimbtn,true)
				guiSetPosition(closeBtn,NX,NY+0.04,true)
				guiSetVisible(closeBtn,true)
			end
		end
	end
end)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == closeBtn then
		guiSetVisible(taslimbtn,false)
		guiSetVisible(closeBtn,false)
		spamtimer = setTimer(function()
			spamtimer = nil
		end,1500,1)
	elseif source == taslimbtn then
		guiSetVisible(taslimbtn,false)
		guiSetVisible(closeBtn,false)
		spamtimer = setTimer(function()
			spamtimer = nil
		end,1500,1)
		triggerServerEvent("mikhamtaslimshamdige",getLocalPlayer(),getLocalPlayer())
	end
end)



TaxiBG = guiCreateWindow(0.31, 0.33, 0.33, 0.25, "Taxi", true)
guiWindowSetMovable(TaxiBG, false)
guiWindowSetSizable(TaxiBG, false)
guiSetAlpha(TaxiBG, 1.00)

TaxiInfo = guiCreateLabel(0.04, 0.19, 0.80, 0.21, "Fasele:\nGheymat:", true, TaxiBG)
guiSetFont(TaxiInfo, "default-bold-small")
guiLabelSetColor(TaxiInfo, 254, 254, 254)
TaxiSubmit = guiCreateButton(0.04, 0.70, 0.21, 0.18, "Pardakht", true, TaxiBG)
guiSetFont(TaxiSubmit, "default-bold-small")
guiSetProperty(TaxiSubmit, "NormalTextColour", "FFFEFDFE")
TaxiCancel = guiCreateButton(0.27, 0.70, 0.33, 0.18, "Pashiman Shodam", true, TaxiBG)
guiSetFont(TaxiCancel, "default-bold-small")
guiSetProperty(TaxiCancel, "NormalTextColour", "FFFEFDFE")
TaxiLabel = guiCreateLabel(0.04, 0.40, 0.88, 0.22, "Agar Mayel Be Raftan Be Maghsade Khod Hastid , Dokme Pardakht ra Bezanid!", true, TaxiBG)
guiSetFont(TaxiLabel, "default-bold-small")
guiLabelSetColor(TaxiLabel, 254, 254, 254)
guiLabelSetHorizontalAlign(TaxiLabel, "left", true)


guiSetProperty(TaxiBG,"Visible","False")


addEvent("showTaxiSurePage",true)
addEventHandler("showTaxiSurePage",getLocalPlayer(),function(thePlayer)
	guiSetProperty(TaxiBG,"Visible","True")
	showCursor(true)
end)



addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == TaxiSubmit then
		guiSetProperty(TaxiBG,"Visible","False")
		showCursor(false)
		triggerServerEvent("Taxi:AcceptByCustomer",getLocalPlayer(),getLocalPlayer())
	elseif source == TaxiCancel then
		guiSetProperty(TaxiBG,"Visible","False")
		showCursor(false)
		triggerServerEvent("Taxi:CancelByCustomer",getLocalPlayer(),getLocalPlayer())
	end
end)
