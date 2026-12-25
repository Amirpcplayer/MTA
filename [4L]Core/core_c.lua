addEventHandler("onClientVehicleDamage",getRootElement(),function()
	if not getVehicleController(source) then
		cancelEvent()
	end
end)
notfSys = exports["[4L]Notification"]
localPlayer = getLocalPlayer()

local sx, sy = guiGetScreenSize()

local texture = dxCreateTexture(1, 1);
local shader = dxCreateShader("files/shader.fx");
engineApplyShaderToWorldTexture(shader, "shad_ped");
dxSetShaderValue(shader, "reTexture", texture);

addEventHandler("onClientResourceStop", resourceRoot,
function ()
	engineRemoveShaderFromWorldTexture(shader, "shad_ped");
end );

addEventHandler("onClientPedDamage", getRootElement(), function()
	if getElementData(source,"PedGM") == true then
		cancelEvent()
	end
end)
--[[
Labels = {}
local StatsFont = guiCreateFont("files/Font2.ttf", 11)
StatsBG = guiCreateStaticImage(0.12, 0.12, 0.75, 0.76, "files/Stats.png", true)
Labels[1] = guiCreateLabel(0.08, 0.09, 0.26, 0.04, "Nickname:", true, StatsBG)
Labels[2] = guiCreateLabel(0.08, 0.19, 0.26, 0.04, "Email:", true, StatsBG)
Labels[3] = guiCreateLabel(0.08, 0.29, 0.26, 0.04, "Referral ID:", true, StatsBG)
Labels[4] = guiCreateLabel(0.08, 0.38, 0.26, 0.04, "Level:", true, StatsBG)
Labels[5] = guiCreateLabel(0.08, 0.48, 0.26, 0.04, "VIP Account:", true, StatsBG)
Labels[6] = guiCreateLabel(0.08, 0.57, 0.26, 0.04, "Register-Date:", true, StatsBG)
Labels[7] = guiCreateLabel(0.08, 0.67, 0.26, 0.04, "Gender:", true, StatsBG)
Labels[8] = guiCreateLabel(0.08, 0.77, 0.26, 0.04, "Name:", true, StatsBG)
Labels[9] = guiCreateLabel(0.08, 0.86, 0.26, 0.04, "Age:", true, StatsBG)
Labels[10] = guiCreateLabel(0.38, 0.09, 0.26, 0.04, "Money:", true, StatsBG)
Labels[11] = guiCreateLabel(0.38, 0.19, 0.26, 0.04, "Respects:", true, StatsBG)
Labels[12] = guiCreateLabel(0.38, 0.29, 0.26, 0.04, "Job:", true, StatsBG)
Labels[13] = guiCreateLabel(0.38, 0.38, 0.26, 0.04, "Faction:", true, StatsBG)
Labels[14] = guiCreateLabel(0.67, 0.09, 0.26, 0.04, "Play Time:", true, StatsBG)
Labels[15] = guiCreateLabel(0.67, 0.19, 0.26, 0.04, "Sleep Time:", true, StatsBG)
Labels[16] = guiCreateLabel(0.67, 0.29, 0.26, 0.04, "Phone Number:", true, StatsBG)
Labels[17] = guiCreateLabel(0.67, 0.38, 0.26, 0.04, "Warns:", true, StatsBG)
Labels[18] = guiCreateLabel(0.67, 0.48, 0.26, 0.04, "Spouse:", true, StatsBG)
Labels[19] = guiCreateLabel(0.67, 0.58, 0.26, 0.04, "Gold:", true, StatsBG)
Labels[20] = guiCreateLabel(0.67, 0.67, 0.26, 0.04, "Serial Lock:", true, StatsBG)
Labels[21] = guiCreateLabel(0.67, 0.77, 0.26, 0.04, "Bank Wallet:", true, StatsBG)
Labels[22] = guiCreateLabel(0.67, 0.87, 0.26, 0.04, "Car Slot:", true, StatsBG)

DefText = {}
DefText[1] = "Nickname"
DefText[2] = "Email:"
DefText[3] = "Referral ID:"
DefText[4] = "Level:"
DefText[5] = "VIP Account:"
DefText[6] = "Register-Date:"
DefText[7] = "Gender:"
DefText[8] = "Name:"
DefText[9] = "Age:"
DefText[10] = "Money:"
DefText[11] = "Respects:"
DefText[12] = "Job:"
DefText[13] = "Faction:"
DefText[14] = "Play Time:"
DefText[15] = "Sleep Time:"
DefText[16] = "Phone Number:"
DefText[17] = "Warns:"
DefText[18] = "Spouse:"
DefText[19] = "Gold:"
DefText[20] = "Serial Lock:"
DefText[21] = "Bank Wallet:"
DefText[22] = "Car Slot:"

for i=1,22 do
	guiSetFont(Labels[i], StatsFont)
	guiLabelSetVerticalAlign(Labels[i], "center")
	if DefText[i] == "Respects:" then 
	BuyLevel = guiCreateButton(0.515,0.180,0.125,0.05,"BuyLevel",true,StatsBG)
	end
end

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == BuyLevel then
		triggerServerEvent("[Stats]buyLevel",getLocalPlayer(),getLocalPlayer())
	end
end)

guiSetProperty(StatsBG,"Visible","False")
spams = {}
bindKey("F1","down",function()
if spams[getLocalPlayer()] then return 
exports["[4L]Notification"]:addNotification("Lotfan Spam Nakonid!","error")
end
	spams[getLocalPlayer()] = setTimer(function()
	spams[getLocalPlayer()] = nil
	end,2000,1,getLocalPlayer())
	if guiGetProperty(StatsBG,"Visible") == "False" then
		guiSetProperty(StatsBG,"Visible","True")
		showCursor(true)
		
		triggerServerEvent("requestDataFromServer",getLocalPlayer(),getLocalPlayer())
	else
		guiSetProperty(StatsBG,"Visible","False")
		showCursor(false)
	end
end)

stat = {}

addEvent("SendDataToClientForStats",true)
addEventHandler("SendDataToClientForStats",getLocalPlayer(),function(thePlayer,Stats)
	for i=1,22 do
		guiSetText(Labels[i],DefText[i])
		stat[Labels[i]]--[[ = true
	end
	
	for i2=1,22 do
		if Labels[i2] then
			if Stats[thePlayer][i2] then
				guiSetText(Labels[i2],guiGetText(Labels[i2]).." "..Stats[thePlayer][i2])
			end
		end
	end
end)

addEventHandler("onClientMouseEnter",getRootElement(),function()
	if stat[source] then
		guiLabelSetColor(source,math.random(1,255),math.random(1,255),math.random(1,255))
	end
end)

addEventHandler("onClientMouseLeave",getRootElement(),function()
	if stat[source] then
		guiLabelSetColor(source,math.random(255,255),math.random(255,255),math.random(255,255))
	end
end)]]


local blockedTasks =
{
	"TASK_SIMPLE_IN_AIR", -- We're falling or in a jump.
	"TASK_SIMPLE_JUMP", -- We're beginning a jump
	"TASK_SIMPLE_LAND", -- We're landing from a jump
	"TASK_SIMPLE_GO_TO_POINT", -- In MTA, this is the player probably walking to a car to enter it
	"TASK_SIMPLE_NAMED_ANIM", -- We're performing a setPedAnimation
	"TASK_SIMPLE_CAR_OPEN_DOOR_FROM_OUTSIDE", -- Opening a car door
	"TASK_SIMPLE_CAR_GET_IN", -- Entering a car
	"TASK_SIMPLE_CLIMB", -- We're climbing or holding on to something
	"TASK_SIMPLE_SWIM",
	"TASK_SIMPLE_HIT_HEAD", -- When we try to jump but something hits us on the head
	"TASK_SIMPLE_FALL", -- We fell
	"TASK_SIMPLE_GET_UP" -- We're getting up from a fall
}

bindKey("r","down",function()
	local task = getPedSimplestTask (localPlayer)

	for idx, badTask in ipairs(blockedTasks) do
		if (task == badTask) then
			return
		end
	end

	triggerServerEvent("reloadThisWeap", getLocalPlayer(),getLocalPlayer())
end)

Plate = guiCreateButton(0.39, 0.54, 0.04, 0.04, "Pelak", true)
guiSetFont(Plate, "default-bold-small")    

guiSetProperty(Plate,"Visible","False")
npelak = nil

ptime = nil

addEvent("showPlatebutton",true)
addEventHandler("showPlatebutton",getLocalPlayer(),function(thePlayer,pelak)
	if not ptime then
		if guiGetProperty(Plate,"Visible") == "False" then
			npelak = pelak
			guiSetProperty(Plate,"Visible","True")
			local x,y = getCursorPosition()
			guiSetPosition(Plate,x,y,true)
		end
	end
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == Plate then
		ptime = setTimer(function()
			ptime = nil
		end,1000,1)
		outputChatBox("Pelake Khodro: "..npelak)
		npelak = nil
		guiSetProperty(Plate,"Visible","False")
	end
end)

locationsbg = guiCreateWindow(0.39, 0.24, 0.23, 0.51, "Locations", true)
guiWindowSetMovable(locationsbg, false)
guiWindowSetSizable(locationsbg, false)
guiSetAlpha(locationsbg, 1.00)

locationsbox = guiCreateComboBox(0.08, 0.13, 0.83, 0.59, "Select a Location", true, locationsbg)

locatebtn = guiCreateButton(0.08, 0.88, 0.22, 0.09, "Locate", true, locationsbg)
closebtn = guiCreateButton(0.70, 0.88, 0.22, 0.09, "Close", true, locationsbg)
cancelbtn = guiCreateButton(0.39, 0.88, 0.22, 0.09, "Cancel", true, locationsbg)

guiSetFont(locatebtn, "default-bold-small")
guiSetProperty(locatebtn, "NormalTextColour", "FFFEFEFE")
guiSetFont(closebtn, "default-bold-small")
guiSetProperty(closebtn, "NormalTextColour", "FFFEFEFE")
guiSetFont(cancelbtn, "default-bold-small")
guiSetProperty(cancelbtn, "NormalTextColour", "FFFEFEFE")

guiSetProperty(locationsbg,"Visible","False")

locations = {}

locations[0] = {"Amoozeshgahe Ranandegi",1722.173828125,-1903.517578125,13.257453918457}
locations[1] = {"Pizza Boy",2111.978515625,-1772.3681640625,12.917412757874}
locations[2] = {"Mashin Forooshi 3",2125.8798828125,-1139.1845703125,24.914628982544}
locations[3] = {"CNN",1208.1416015625,-1748.908203125,13.259467124939}
locations[4] = {"Bank",1461.3623046875,-1030.1552734375,23.321146011353}
locations[5] = {"Hotel",1498.7578125,-1585.4619140625,13.244524002075}
locations[6] = {"Mashin Forooshi 1",1344.8564453125,-984.3193359375,29.208086013794}
locations[7] = {"Civilian Spawn",1282.5341796875,-1329.2099609375,13.378747940063}
locations[8] = {"News Reporter",641.5029296875,-1357.9853515625,13.079931259155}
locations[9] = {"Edare Police",1533.0791015625,-1673.1904296875,13.048879623413}
locations[10] = {"Skin Shop",459.8359375,-1501.068359375,31.039342880249}
locations[11] = {"Mashin Forooshi 2",1109.873046875,-1793.794921875,16.59375}
locations[12] = {"Medic Department",2041.3505859375,-1408.9580078125,17.1640625}
locations[13] = {"Zendan",574.2978515625,-2596.376953125,6.7114667892456}
locations[14] = {"Paintball",2690.298828125,-1699.2294921875,10.483009338379}
locations[15] = {"Mechanic",830.21875,-1973.5771484375,12.89999961853}
locations[16] = {"Semsari",2532.1650390625,-2105.5517578125,13.284329414368}
locations[17] = {"Edare Amoozesh",1616.34765625,-2159.490234375,13.5546875}
locations[18] = {"Super Market",1830.037109375,-1842.451171875,13.578125}
locations[19] = {"Artesh", -545.353515625,-490.3291015625,25.5234375}
locations[20] = {"F.B.I",337.69140625,-1546.736328125,33.162464141846}
locations[21] = {"Street Washer",1018.404296875,-1092.130859375,23.619455337524}
locations[22] = {"Ghavasi",-73.91796875,-784.5546875,7.7177987098694}
locations[23] = {"Ghasabi",2466.3623046875,-2114.9716796875,14.462404251099}
locations[24] = {"Bus Driver",1777.8828125,-2067.548828125,13.382227897644}
locations[25] = {"Garbage Man",2183.8876953125,-1985.4140625,13.338114738464}
locations[26] = {"Trucker",-93.7216796875,-1129.9970703125,1.0988719463348}
locations[27] = {"Mokhaberat",1631.5849609375,-1169.00390625,24.078125}
locations[28] = {"Shooting Range",1366.0673828125,-1280.5703125,13.546875}




for i=0,#locations do
	guiComboBoxAddItem(locationsbox, locations[i][1])
end

addEvent("showlocationspage",true)
addEventHandler("showlocationspage",getLocalPlayer(),function()
	guiSetProperty(locationsbg,"Visible","True")
	showCursor(true)
	guiSetText(locationsbox,"Select a Location")
end)

addEvent("forcecloselocations",true)
addEventHandler("forcecloselocations",getLocalPlayer(),function()
	guiSetProperty(locationsbg,"Visible","False")
	showCursor(false)
	guiSetText(locationsbox,"Select a Location")
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == closebtn then
		guiSetProperty(locationsbg,"Visible","False")
		guiSetText(locationsbox,"Select a Location")
		showCursor(false)
	elseif source == locatebtn then
		if guiComboBoxGetSelected(locationsbox) >= 0 then 
			triggerServerEvent("locatemarkerforplayer",getLocalPlayer(),getLocalPlayer(),guiComboBoxGetSelected(locationsbox))
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Makan ra Entekhab Konid!","success")
		end
	elseif source == cancelbtn then
		triggerServerEvent("removemarkerforplayer",getLocalPlayer(),getLocalPlayer())
	end
end)

addEventHandler("onClientVehicleCollision", getRootElement(),function (collider,force, bodyPart, x, y, z, nx, ny, nz) 
    if collider and getElementType(collider) == "player" then
		if not isElementFrozen(source) then
			if collider ~= source then
				if not getVehicleOccupant(source,0) then
					setElementFrozen(source, true)
					setTimer(setElementFrozen, 1000, 1, source, false)
				end
			end
		end
	end
end)

function playPaycheckSound(thePlayer)
	if thePlayer == getLocalPlayer() then
		local soundPaycheck = playSound("files/paycheck.mp3",false)
		setSoundVolume(soundPaycheck,1.00)
	end
end
addEvent("playPaycheck",true)
addEventHandler("playPaycheck", getLocalPlayer(), playPaycheckSound)


addEvent("syncKnockDownHoverboard",true)
addEventHandler("syncKnockDownHoverboard",getLocalPlayer(),function(thePlayer,bool)
	setPedCanBeKnockedOffBike(getLocalPlayer(),bool)
end)



Mira = 0
Recoils = {}
Default_Recoil = 10
crosshairpanel = {}

addEventHandler("onClientResourceStart", resourceRoot,
    function()
		
		setPlayerHudComponentVisible( "crosshair", true )
		local screenW, screenH = guiGetScreenSize()
        crosshairpanel["bg"] = guiCreateWindow((screenW - 280) / 2, (screenH - 259) / 2, 280, 259, "Crosshair", false)
        guiWindowSetSizable(crosshairpanel["bg"], false)
		guiSetVisible(crosshairpanel["bg"], false)

        crosshairpanel["scroll"] = guiCreateScrollPane(10, 28, 260, 194, false, crosshairpanel["bg"])

		for i = 1, 15 do
			for k = 1, 4 do
				Mira = Mira + 1
				if fileExists('img/'..Mira..'.png') then
					Recoils[Mira] = guiCreateStaticImage(0 + (60 * (k-1)), 0 + (60 * (i-1)), 50, 50, 'img/'..Mira..'.png', false,crosshairpanel["scroll"])
				end
			end
		end
		
		for k, v in ipairs(Recoils) do
			addEventHandler ( "onClientGUIClick", v, function()
				Crosshair_table = dxCreateShader("img/texreplace.fx")
				engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
				dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/'..k..'.png'))
				exports["[4L]Notification"]:addNotification("Crosshaire Shoma Taghir Yaft!"..k.."","success")
				guiSetVisible(crosshairpanel["bg"], false)
				showCursor(false)
				if xmlLoadFile("crosshair.xml") then
					xmlx = xmlLoadFile("crosshair.xml")
					usernameChild = xmlFindChild(xmlx,"id",0)
					xmlNodeSetValue(usernameChild,k)
					xmlSaveFile(xmlx)
				end
			end, false)
		end

        activation["submit"] = guiCreateButton(71, 226, 127, 23, "Set Default", false, crosshairpanel["bg"])

		addEventHandler ( "onClientGUIClick", activation["submit"], function()
			if xmlLoadFile("crosshair.xml") then
				xmlx = xmlLoadFile("crosshair.xml")
				usernameChild = xmlFindChild(xmlx,"id",0)
				xmlNodeSetValue(usernameChild,1)
				xmlSaveFile(xmlx)
				guiSetVisible(crosshairpanel["bg"], false)
				showCursor(false)
				exports["[4L]Notification"]:addNotification("Crosshaire Shoma Taghir Yaft!","success")
				Crosshair_table = dxCreateShader("img/texreplace.fx")
				engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
				dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/1.png'))
			end
		end, false)
    end
)


if not xmlLoadFile("crosshair.xml") then
	xml = xmlCreateFile("crosshair.xml","crosshair")
	usernameChild = xmlCreateChild(xml,"id")
	xmlNodeSetValue(usernameChild,1)
	xmlSaveFile(xml)
	Crosshair_table = dxCreateShader("img/texreplace.fx")
	engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
	dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/1.png'))
else
	xmlx = xmlLoadFile("crosshair.xml")
	usernameChild = xmlFindChild(xmlx,"id",0)
	if fileExists('img/'..xmlNodeGetValue(usernameChild)..'.png') then
		Crosshair_table = dxCreateShader("img/texreplace.fx")
		engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
		dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/'..xmlNodeGetValue(usernameChild)..'.png'))
	else
		xmlNodeSetValue(usernameChild,1)
		Crosshair_table = dxCreateShader("img/texreplace.fx")
		engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
		dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/1.png'))
	end
	xmlSaveFile(xmlx)
end

addCommandHandler("recoil",function()
	if guiGetVisible(crosshairpanel["bg"]) then
		guiSetVisible(crosshairpanel["bg"], false)
		showCursor(false)
	else
		guiSetVisible(crosshairpanel["bg"], true)
		showCursor(true)
	end
end)

addEvent("SendClientCrossHair",true)
addEventHandler("SendClientCrossHair", root,
function()
	if xmlLoadFile("crosshair.xml") then
		xmlx = xmlLoadFile("crosshair.xml")
		usernameChild = xmlFindChild(xmlx,"id",0)
		Crosshair_table = dxCreateShader("img/texreplace.fx")
		engineApplyShaderToWorldTexture(Crosshair_table, "siteM16")
		dxSetShaderValue(Crosshair_table, "gTexture", dxCreateTexture('img/'..xmlNodeGetValue(usernameChild)..'.png'))
		xmlSaveFile(xmlx)
	end
end)



passbg = guiCreateWindow(0.24, 0.21, 0.52, 0.57, "Change Password", true)
guiWindowSetSizable(passbg, false)
guiSetAlpha(passbg, 0.70)

passchange = guiCreateButton(0.04, 0.85, 0.16, 0.10, "Change", true, passbg)
local font0_font4 = guiCreateFont("files/font4.ttf", 15)
guiSetFont(passchange, font0_font4)
guiSetProperty(passchange, "NormalTextColour", "FFEDE339")
passcancel = guiCreateButton(0.23, 0.85, 0.16, 0.10, "Cancel", true, passbg)
guiSetFont(passcancel, font0_font4)
guiSetProperty(passcancel, "NormalTextColour", "FFFE272C")
passlabel = guiCreateLabel(0.01, 0.06, 0.97, 0.46, "Dar In Panel Shoma Mitavanid Passworde Khod ra Avaz Konid\nPassworde Jadide Khod ra Dar Kadre Zir Benevisid\nBaraye Avaz Kardane Password Rooye Dokme Change Click Konid\nAgar Pashiman Shodid Az Dokme Cancel Estefade Konid", true, passbg)
local font1_font5 = guiCreateFont("files/font5.ttf", 16)
guiSetFont(passlabel, font1_font5)
guiLabelSetHorizontalAlign(passlabel, "center", true)
guiLabelSetVerticalAlign(passlabel, "center")
passedit = guiCreateEdit(0.25, 0.59, 0.49, 0.07, "", true, passbg)
guiEditSetMaxLength(passedit, 20)

guiSetProperty(passbg,"Visible","False")

addEvent("ShowChangePasswordPanel",true)
addEventHandler("ShowChangePasswordPanel",getLocalPlayer(),function(thePlayer)
	if thePlayer == localPlayer then
		guiSetProperty(passbg,"Visible","True")
		showCursor(true)
	end
end)

addEvent("hidepasspanel",true)
addEventHandler("hidepasspanel",getLocalPlayer(),function(thePlayer)
	if thePlayer == localPlayer then
		guiSetProperty(passbg,"Visible","False")
		showCursor(false)
	end
end)

function playClickSound()
	local sound = playSound("files/Click.mp3",false)
	setSoundVolume(sound,1.00)
end

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == passcancel then
		playClickSound()
		guiSetProperty(passbg,"Visible","False")
		showCursor(false)
	elseif source == passchange then
		playClickSound()
		local pass = guiGetText(passedit)
		if #pass >= 1 and not string.find(string.lower(pass)," ") then
			triggerServerEvent("changeMyPass",getLocalPlayer(),getLocalPlayer(),tostring(pass))
		else
			notfSys:addNotification("Lotfan Passworde Sahih Vared Konid!","error")
		end
	end
end)


renthotel = guiCreateButton(0.43, 0.34, 0.09, 0.04, "Ejare ($1000)", true)
leavehotel = guiCreateButton(0.43, 0.34, 0.09, 0.04, "Tarke Hotel", true)
hotelclose = guiCreateButton(0.43, 0.38, 0.09, 0.04, "Bastan", true)
guiSetProperty(renthotel, "NormalTextColour", "FF00FF00")
guiSetProperty(leavehotel, "NormalTextColour", "FFFE0000")
guiSetProperty(hotelclose, "NormalTextColour", "FFFE0000")
local HotelFont = guiCreateFont("files/Font2.ttf", 11)
guiSetFont(renthotel,HotelFont)
guiSetFont(leavehotel,HotelFont)
guiSetFont(hotelclose,HotelFont)

guiSetVisible(renthotel,false)
guiSetVisible(leavehotel,false)
guiSetVisible(hotelclose,false)

spamtimer2 = nil
--[[
spamtimer = setTimer(function()
			spamtimer = nil
		end,1500,1)
]]
addEvent("showhotelpage",true)
addEventHandler("showhotelpage",getLocalPlayer(),function(thePlayer)
	if thePlayer == getLocalPlayer() then
		if guiGetVisible(hotelclose) == false then
			if not spamtimer2 then
				local X,Y = getCursorPosition()
				guiSetPosition(renthotel,X,Y,true)
				guiSetVisible(renthotel,true)
				local NX,NY = guiGetPosition(renthotel,true)
				guiSetPosition(leavehotel,NX,NY+0.04,true)
				guiSetPosition(hotelclose,NX,NY+0.08,true)
				guiSetVisible(hotelclose,true)
				guiSetVisible(leavehotel,true)
			end
		end
	end
end)



addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == hotelclose then
		guiSetVisible(renthotel,false)
		guiSetVisible(leavehotel,false)
		guiSetVisible(hotelclose,false)
		spamtimer2 = setTimer(function()
			spamtimer2 = nil
		end,1500,1)
	elseif source == leavehotel then
		triggerServerEvent("hotel:tark",getLocalPlayer(),getLocalPlayer())
	elseif source == renthotel then
		triggerServerEvent("hotel:rent",getLocalPlayer(),getLocalPlayer())
	end
end)

activation = {}

activation["bg"] = guiCreateWindow(0.26, 0.21, 0.49, 0.57, "Activation", true)
guiWindowSetSizable(activation["bg"], false)
guiSetProperty(activation["bg"], "CaptionColour", "FFFEFEFE")

activation["tozihat"] = guiCreateLabel(0.12, 0.13, 0.75, 0.25, "Baraye Active Kardane Account , Be Email Niyaz Darid!\nAddresse Emaile Vaghei Khod ra Dar Kadre Zir Vared Konid\n", true, activation["bg"])
local font0_font4 = guiCreateFont("files/font4.ttf", 12)
guiSetFont(activation["tozihat"], font0_font4)
guiLabelSetHorizontalAlign(activation["tozihat"], "center", false)
guiLabelSetVerticalAlign(activation["tozihat"], "center")
activation["email"] = guiCreateEdit(0.23, 0.43, 0.55, 0.07, "", true, activation["bg"])
guiEditSetMaxLength(activation["email"], 60)
activation["tayid"] = guiCreateButton(0.12, 0.80, 0.25, 0.13, "Sabte Email", true, activation["bg"])
local font1_font4 = guiCreateFont("files/font4.ttf", 14)
guiSetFont(activation["tayid"], font1_font4)
guiSetProperty(activation["tayid"], "NormalTextColour", "FF1BF40A")
activation["cancel"] = guiCreateButton(0.64, 0.80, 0.25, 0.13, "Cancel", true, activation["bg"])
guiSetFont(activation["cancel"], font1_font4)
guiSetProperty(activation["cancel"], "NormalTextColour", "FFFD0000")

activation["checkbox"] = guiCreateCheckBox(0.23, 0.49, 0.53, 0.08, "Ghavanine Server ra Motale'e Kardam", false, true, activation["bg"])


emailcode = {}

emailcode["bg"] = guiCreateWindow(0.35, 0.39, 0.34, 0.23, "Code", true)
guiWindowSetMovable(emailcode["bg"], false)
guiWindowSetSizable(emailcode["bg"], false)
guiSetProperty(emailcode["bg"], "CaptionColour", "FF14CA0B")

emailcode["tozihat"] = guiCreateLabel(0.05, 0.12, 0.89, 0.26, "Yek Code Be Emaile Shoma Ersal Shod\nBaraye Active Shodane Account , Code ra Dar Kadre Zir Vared Konid!", true, emailcode["bg"])
guiLabelSetHorizontalAlign(emailcode["tozihat"], "center", false)
guiLabelSetVerticalAlign(emailcode["tozihat"], "center")
emailcode["code"] = guiCreateEdit(0.29, 0.43, 0.43, 0.15, "", true, emailcode["bg"])
emailcode["active"] = guiCreateButton(0.07, 0.70, 0.20, 0.20, "Active", true, emailcode["bg"])
local XXXXX = guiCreateFont("files/font4.ttf", 12)
guiSetFont(emailcode["active"], XXXXX)
guiSetProperty(emailcode["active"], "NormalTextColour", "FF65CF08")
emailcode["cancel"] = guiCreateButton(0.74, 0.70, 0.20, 0.20, "Cancel", true, emailcode["bg"])
guiSetFont(emailcode["cancel"], XXXXX)
guiSetProperty(emailcode["cancel"], "NormalTextColour", "FFD40000")    

guiSetVisible(emailcode["bg"],false)
guiSetVisible(activation["bg"],false)


addEvent("toggleActivation",true)
addEventHandler("toggleActivation",getLocalPlayer(),function(thePlayer,bool)
	guiSetVisible(activation["bg"],bool)	
	showCursor(bool)
	
	if bool == false then
		guiSetVisible(emailcode["bg"],false)
	end
	guiSetText(activation["email"],"")
	guiCheckBoxSetSelected(activation["checkbox"],false)
end)

addEvent("resumeActivation",true)
addEventHandler("resumeActivation",getLocalPlayer(),function(thePlayer)
	guiSetVisible(activation["bg"],false)
	guiSetVisible(emailcode["bg"],true)
	
	guiSetText(emailcode["code"],"")
end)

function isValidMail( mail )
    assert( type( mail ) == "string", "Bad argument @ isValidMail [string expected, got " .. tostring( mail ) .. "]" )
    return mail:match( "[A-Za-z0-9%.%%%+%-]+@[A-Za-z0-9%.%%%+%-]+%.%w%w%w?%w?" ) ~= nil
end

addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == activation["cancel"] then
		guiSetVisible(activation["bg"],false)
		guiSetVisible(emailcode["bg"],false)
		
		showCursor(false)
		
		guiSetText(activation["email"],"")
		guiCheckBoxSetSelected(activation["checkbox"],false)
		
		triggerServerEvent("syncoffactivation",getLocalPlayer(),getLocalPlayer())
	elseif source == activation["tayid"] then
		if guiCheckBoxGetSelected(activation["checkbox"]) == true then
			local definedMail = guiGetText(activation["email"])
			if #definedMail >= 1 and not string.find(definedMail," ") and isValidMail(definedMail) then
				triggerServerEvent("requestActivation",getLocalPlayer(),getLocalPlayer(),definedMail)
			else
				notfSys:addNotification("Lotfan yek Emaile Sahih Vared Konid!","error")
			end
		else
			notfSys:addNotification("Lotfan Ghavanine Server ro Motale'e Konid!","error")
		end
	elseif source == emailcode["active"] then
		local codesh = guiGetText(emailcode["code"])
		if #codesh >= 1 and not string.find(codesh," ") then
			triggerServerEvent("enterCodeForActivation",getLocalPlayer(),getLocalPlayer(),codesh)
		else
			notfSys:addNotification("Lotfan yek Code Sahih Vared Konid!","error")
		end
	elseif source == emailcode["cancel"] then
		guiSetVisible(activation["bg"],false)
		guiSetVisible(emailcode["bg"],false)
		
		showCursor(false)
		
		guiSetText(activation["email"],"")
		guiCheckBoxSetSelected(activation["checkbox"],false)
		
		triggerServerEvent("syncoffactivation",getLocalPlayer(),getLocalPlayer())
	end
end)


--[[
chatlogbg = guiCreateWindow(0.15, 0.13, 0.71, 0.74, "CHAT", true)
guiWindowSetMovable(chatlogbg, false)
guiWindowSetSizable(chatlogbg, false)
guiSetAlpha(chatlogbg, 1.00)
chattab = guiCreateTabPanel(0.01, 0.12, 0.98, 0.86, true, chatlogbg)
globaltab = guiCreateTab("Global", chattab)
globalchatscroll = guiCreateScrollPane(0.00, 0.01, 0.99, 0.96, true, globaltab)
globalchatlabel = guiCreateLabel(0.05, 0.01, 0.98, 50.00, "", true, globalchatscroll)
chatbtnrefresh = guiCreateButton(0.01, 0.05, 0.08, 0.06, "Refresh", true, chatlogbg)
chatbtnclose = guiCreateButton(0.10, 0.05, 0.08, 0.06, "Close", true, chatlogbg)

guiSetVisible(chatlogbg,false)

addEvent("togglechatlog",true)
addEventHandler("togglechatlog",getLocalPlayer(),function(thePlayer,booling,logtext)
	guiSetVisible(chatlogbg,booling)
	showCursor(booling)
	
	guiSetText(globalchatlabel,logtext)
end)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == chatbtnclose then
		guiSetVisible(chatlogbg,false)
		showCursor(false)
	end
end)]]--



refbg = guiCreateWindow(0.26, 0.21, 0.49, 0.58, "Referral", true)
guiWindowSetMovable(refbg, false)
guiWindowSetSizable(refbg, false)
guiSetAlpha(refbg, 1.00)

reftab = guiCreateTabPanel(0.01, 0.05, 0.97, 0.93, true, refbg)

reflist = guiCreateTab("List", reftab)

totalrespect = guiCreateLabel(0.00, 0.01, 1.00, 0.08, "Total Respects Received:", true, reflist)
guiSetFont(totalrespect, "default-bold-small")
guiLabelSetHorizontalAlign(totalrespect, "center", false)
guiLabelSetVerticalAlign(totalrespect, "center")
refgrid = guiCreateGridList(0.05, 0.09, 0.9, 0.88, true, reflist)
guiGridListAddColumn(refgrid, "Name", 0.6)
guiGridListAddColumn(refgrid, "Respects", 0.35)


guiSetVisible(refbg,false)

spamtimer3 = nil
addCommandHandler("reflist",function()
	if guiGetVisible(refbg) == false then
		if not spamtimer3 then
			guiSetVisible(refbg,true)
			showCursor(true)
			triggerServerEvent("toggleReferralList",getLocalPlayer(),getLocalPlayer())
			spamtimer3 = setTimer(function()
				spamtimer3 = nil
			end,5000,1)
		end
	else
		guiSetVisible(refbg,false)
		showCursor(false)
		guiGridListClear(refgrid)
	end
end)


addEvent("addNewReferral",true)
addEventHandler("addNewReferral",getLocalPlayer(),function(thePlayer,pName,pRefRespect)
	local RowIndex = tonumber(guiGridListAddRow(refgrid))
	guiGridListSetItemText(refgrid, RowIndex, 1, pName, false, false)
	guiGridListSetItemText(refgrid, RowIndex, 2, pRefRespect, false, false)
end)

addEvent("showOffTotalReceived",true)
addEventHandler("showOffTotalReceived",getLocalPlayer(),function(thePlayer,meghdar)
	guiSetText(totalrespect,"Total Respects Received: "..meghdar.."")
end)

addEvent("playCNN",true)
addEventHandler("playCNN",getLocalPlayer(),function()
	playSound("files/ad.mp3",false)
end)


bindKey("crouch","down",function()
	if getPlayerName(getLocalPlayer()) ~= "Reza" then
		triggerServerEvent("handleCrouch",getLocalPlayer(),getLocalPlayer())
	end
end)





bindKey("x","down",function()
	showCursor(not isCursorShowing())
end)

addEventHandler ( "onClientPlayerDamage",root,
function (attackeresh)
    if getElementData(source,"invincible") then
		cancelEvent()
    end
	if getElementData(source,"inSleep") then
        cancelEvent()
    end
end)

 
addEventHandler("onClientPlayerStealthKill",localPlayer,
function (targetPlayer)
    if getElementData(targetPlayer,"invincible") then
        cancelEvent()
    end
	if getElementData(targetPlayer,"inSleep") then
        cancelEvent()
    end
end)


addEventHandler("onClientPlayerRadioSwitch", getLocalPlayer(), function()
	cancelEvent()
end)

spamtimer = nil

bindKey("k","down",function()
	if spamtimer then
		return
	end
	spamtimer = setTimer(function()
		spamtimer = nil
	end,1000,1)
	triggerServerEvent( "toggleVehicleDoor", getLocalPlayer() , getLocalPlayer() , 1 )
end)
bindKey("j","down",function()
	if spamtimer then
		return
	end
	spamtimer = setTimer(function()
		spamtimer = nil
	end,1000,1)
	triggerServerEvent( "toggleVehicleDoor", getLocalPlayer() , getLocalPlayer() , 0 )
end)
bindKey("i","down",function()
	if spamtimer then
		return
	end
	spamtimer = setTimer(function()
		spamtimer = nil
	end,1000,1)
	triggerServerEvent( "toggleVehicleDoor", getLocalPlayer() , getLocalPlayer() , 3 )
end)
bindKey("m","down",function()
	if spamtimer then
		return
	end
	spamtimer = setTimer(function()
		spamtimer = nil
	end,1000,1)
	triggerServerEvent( "toggleVehicleDoor", getLocalPlayer() , getLocalPlayer() , 10 )
end)

bindKey("F9","down",function()
	if spamtimer then
		return
	end
	spamtimer = setTimer(function()
		spamtimer = nil
	end,1000,1)
	setElementData(getLocalPlayer(),"disAll",not getElementData(getLocalPlayer(),"disAll"))
	showChat(not getElementData(getLocalPlayer(),"disAll"))
	if getElementData(getLocalPlayer(),"disAll") == false then
		setPlayerHudComponentVisible("radar", true)
	else
		setPlayerHudComponentVisible("radar", false)
	end
end)


addEvent("EngineOn",true)
addEventHandler("EngineOn",root,function()
	EngineOn = true

end)
addEvent("EngineOff",true)
addEventHandler("EngineOff",root,function()
	EngineOn = false

end)


spamtimer1 = false
bindKey ("1", "down",
function()
	if not spamtimer1 == true then
	if isPedInVehicle (localPlayer) then
		local veh = getPedOccupiedVehicle(getLocalPlayer())
		local id = getElementModel(veh)
		spamtimer1 = setTimer(function()
			spamtimer1 = false
		end,1500,1)
		if id ~= "481" then
			---local engineSound = playSound("sound/engine.mp3")
			----setSoundVolume(engineSound,2)
			triggerServerEvent("roshanKon", getLocalPlayer())
		end
	else
		--outputChatBox("#ff0000Shoma Piade ied!",0, 200, 100, true)
	end
	end
end)
