local notfSys = exports["[4L]Notification"]
player = getLocalPlayer()

function removeHex(text, digits)
    assert(type(text) == "string", "Bad argument 1 @ removeHex [String expected, got " .. tostring(text) .. "]")
    assert(digits == nil or (type(digits) == "number" and digits > 0), "Bad argument 2 @ removeHex [Number greater than zero expected, got " .. tostring(digits) .. "]")
    return string.gsub(text, "#" .. (digits and string.rep("%x", digits) or "%x+"), "")
end

function convertNumber( number )  
	local formatted = number  
	while true do      
		formatted, k = string.gsub( formatted, "^(-?%d+)(%d%d%d)", '%1,%2' )    
		if ( k==0 ) then      
			break   
		end  
	end  
	return formatted
end

-- Tables
dsgui = {}
dslabel = {}
dsbtn = {}
isbtn = {}
surebtn = {}
isbtn2 = {}
cardata = {}
spam = nil
carbg = {}

-- Fonts
local Font1 = guiCreateFont("Data/font1.ttf", 16)
local Font2 = guiCreateFont("Data/font1.ttf", 14)
local Font3 = guiCreateFont("Data/font1.ttf", 12)

-- GUI 
dsgui["bg"] = guiCreateStaticImage(0.21, 0.17, 0.59, 0.65, "Data/bg1.png", true)

dsbtn[1] = guiCreateStaticImage(0.71, 0.58, 0.22, 0.14, "Data/gold.png", true, dsgui["bg"])
dsbtn[2] = guiCreateStaticImage(0.71, 0.42, 0.22, 0.14, "Data/cash.png", true, dsgui["bg"])
dsbtn[3] = guiCreateStaticImage(0.71, 0.26, 0.22, 0.14, "Data/test.png", true, dsgui["bg"])
dsbtn[4] = guiCreateStaticImage(0.71, 0.74, 0.22, 0.14, "Data/close.png", true, dsgui["bg"])
dslabel[1] = guiCreateLabel(0.21, 0.29, 0.50, 0.06, "", true, dsgui["bg"])
dslabel[2] = guiCreateLabel(0.31, 0.39, 0.41, 0.06, "", true, dsgui["bg"])
dslabel[3] = guiCreateLabel(0.34, 0.50, 0.37, 0.06, "", true, dsgui["bg"])
dslabel[4] = guiCreateLabel(0.23, 0.60, 0.48, 0.06, "", true, dsgui["bg"])
dslabel[5] = guiCreateLabel(0.31, 0.71, 0.40, 0.06, "", true, dsgui["bg"])

for i=1,#dslabel do
	guiSetFont(dslabel[i], Font1)
	guiLabelSetVerticalAlign(dslabel[i], "center")    
end

for i=1,#dsbtn do
	isbtn[dsbtn[i]] = i
end

-- Sure PAGE
surebg = guiCreateStaticImage(0.20, 0.30, 0.59, 0.39, "Data/bg2.png", true)

surebtn[1] = guiCreateStaticImage(0.81, 0.52, 0.13, 0.33, "Data/x.png", true, surebg)
surebtn[2] = guiCreateStaticImage(0.68, 0.52, 0.13, 0.33, "Data/tick.png", true, surebg)
suretext = guiCreateLabel(0.07, 0.19, 0.85, 0.34, "Aya Mikhahid In Khodro ra Be Gheymate $150000 Kharidari Konid ?", true, surebg)
guiSetFont(suretext, Font2)
guiLabelSetColor(suretext, 136, 137, 5)
guiLabelSetHorizontalAlign(suretext, "center", true)
guiLabelSetVerticalAlign(suretext, "center")
    
for i=1,#surebtn do
	isbtn2[surebtn[i]] = i
end

-- Alert PAGE
alertbg = guiCreateStaticImage(0.20, 0.30, 0.59, 0.39, "Data/bg2.png", true)

alertOK = guiCreateStaticImage(0.81, 0.52, 0.13, 0.33, "Data/x.png", true, alertbg)
alertmsg = guiCreateLabel(0.07, 0.19, 0.85, 0.34, "Aya Mikhahid In Khodro ra Be Gheymate $150000 Kharidari Konid ?", true, alertbg)
guiSetFont(alertmsg, Font2)
guiLabelSetColor(alertmsg, 136, 137, 5)
guiLabelSetHorizontalAlign(alertmsg, "center", true)
guiLabelSetVerticalAlign(alertmsg, "center")

-- Carinfo

carinfobg = guiCreateStaticImage(0.16, 0.12, 0.67, 0.75, "Data/bg3.png", true)
carinfoscroll = guiCreateScrollPane(0.08, 0.09, 0.84, 0.81, true, carinfobg)

guiSetVisible(dsgui["bg"],false)
guiSetVisible(surebg,false)
guiSetVisible(alertbg,false)
guiSetVisible(carinfobg,false)


-- SCRIPTING

whatsure = "none"
mysound = nil

function askSure(msg,whattosure)
	guiSetVisible(surebg,true)
	guiSetText(suretext,msg)
	whatsure = string.lower(tostring(whattosure))
	
end

function showAlert(msg)
	guiSetVisible(alertbg,true)
	guiSetVisible(dsgui["bg"],false)
	guiSetVisible(surebg,false)
	guiSetText(alertmsg,msg)	
end

function soundEffect(effect)
	if mysound then
		if isElement(mysound) then
			stopSound(mysound)
		end
		mysound = nil
	end
	mysound = playSound("Data/seda/"..effect..".mp3",false)
	setSoundVolume(mysound,0.8)
end

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if isbtn[source] or isbtn2[source] or source == alertOK then
		guiSetAlpha(source,0.5)
	end
	
	if isbtn[source] == 1 then
		notfSys:addNotification("Gheymat: "..pgold.." Gold","info")
	end
	if isbtn[source] == 2 then
		notfSys:addNotification("Gheymat: $"..pcash,"info")
	end
end)
	
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if isbtn[source] or isbtn2[source] or source == alertOK then
		guiSetAlpha(source,1.0)
	end
end)

addEvent("toggleDS",true)
addEvent("setupDS",true)
addEvent("displayAlert",true)
addEvent("displayVehicleInformation",true)
addEvent("toggleCarinfo",true)

addEventHandler("toggleDS",getLocalPlayer(),function(thePlayer,Bool,what2)
	if spam then
		return
	end
	guiSetVisible(dsgui["bg"],Bool)
	showCursor(Bool)
	
	if what2 and what2 == "all" then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(surebg,false)
		guiSetVisible(alertbg,false)
		showCursor(false)
		setupSpamTimer()
	end
end)

addEventHandler("setupDS",getLocalPlayer(),function(thePlayer,temptable,vehid,cashprice,goldprice)
	for i=1,#dslabel do
		if dslabel[i] then
			guiSetText(dslabel[i],temptable[i])
		end
	end
	
	pgold = tonumber(goldprice)
	pcash = tonumber(cashprice)
	pmodel = tonumber(vehid)
end)

addEventHandler("displayAlert",getLocalPlayer(),function(msg,haveError)
	showAlert(msg)
	if haveError == "error" then
		soundEffect("error")
	else
		soundEffect("click")
	end
end)

addEvent("ask_Sure",true)
addEventHandler("ask_Sure",getLocalPlayer(),function(thePlayer,texts,xyz)
	guiSetVisible(dsgui["bg"],false)
	guiSetVisible(alertbg,false)
	askSure(texts,xyz)
	setupSpamTimer()
	soundEffect("click")
	showCursor(true)
end)

function setupSpamTimer()
	if spam then
		if isTimer(spam) then
			killTimer(spam)
		end
		spam = nil
	end
	spam = setTimer(function()
		spam = nil
	end,2000,1)
end

addEventHandler("onClientGUIClick",getRootElement(),function()
	local s = source
	if s == dsbtn[4] then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(surebg,false)
		guiSetVisible(alertbg,false)
		showCursor(false)
		setupSpamTimer()
		soundEffect("click")
	elseif s == dsbtn[1] then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(alertbg,false)
		askSure("Aya Mikhahid In Khodro ra Ba "..pgold.." Gold Kharidari Konid ?","goldbuy")
		setupSpamTimer()
		soundEffect("click")
	elseif s == dsbtn[3] then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(alertbg,false)
		askSure("Aya Mikhahid In Khodro ra Test Konid? Hazine: $10,000","testcar")
		setupSpamTimer()
		soundEffect("click")
	elseif s == dsbtn[2] then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(alertbg,false)
		askSure("Aya Mikhahid In Khodro ra Ba $"..pcash.." Kharidari Konid ?","cashbuy")
		setupSpamTimer()
		soundEffect("click")
	elseif s == surebtn[1] then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(surebg,false)
		guiSetVisible(alertbg,false)
		showCursor(false)
		setupSpamTimer()
		soundEffect("click")
		triggerServerEvent("syncSellCarCancellation",player,player)
	elseif s == alertOK then
		guiSetVisible(dsgui["bg"],false)
		guiSetVisible(surebg,false)
		guiSetVisible(alertbg,false)
		showCursor(false)
		setupSpamTimer()
		soundEffect("click")
	elseif s == surebtn[2] then
		if whatsure == "goldbuy" then
			triggerServerEvent("purchaseCar",player,player,"gold",pcash,pgold,pmodel)
		elseif whatsure == "cashbuy" then
			triggerServerEvent("purchaseCar",player,player,"cash",pcash,pgold,pmodel)
		elseif whatsure == "testcar" then
			guiSetVisible(dsgui["bg"],false)
			guiSetVisible(surebg,false)
			guiSetVisible(alertbg,false)
			showCursor(false)
			setupSpamTimer()
			triggerServerEvent("requestTestCar",player,player,pmodel)
		elseif whatsure == "sellcar_server" then
			guiSetVisible(dsgui["bg"],false)
			guiSetVisible(surebg,false)
			guiSetVisible(alertbg,false)
			showCursor(false)
			setupSpamTimer()
			triggerServerEvent("requestSellVehicle",player,player)
		end
		setupSpamTimer()
	end
end)


lastY = 0.02
lastID = 0

addEventHandler("toggleCarinfo",getLocalPlayer(),function(thePlayer,bool)
	guiSetVisible(carinfobg,bool)
	showCursor(bool)
	
	if bool == true then
		for i=1,lastID do			
			if cardata[i] then
				for i2=1,7 do
					if cardata[i][i2] then
						if isElement(cardata[i][i2]) then
							destroyElement(cardata[i][i2])
						end
						cardata[i][i2] = nil
					end
				end
			end
			
			if cardata[i] then
				cardata[i] = nil
			end
			
			if carbg[i] then
				destroyElement(carbg[i])
				carbg[i] = nil
			end
		end
		lastY = 0.02
		lastID = 0
		notfSys:addNotification("Baraye Bastan: Dokme 'C'","info")
	end
end)

bindKey("C","down",function()
	if guiGetVisible(carinfobg) == true then		
		for i=1,lastID do			
			if cardata[i] then
				for i2=1,7 do
					if cardata[i][i2] then
						if isElement(cardata[i][i2]) then
							destroyElement(cardata[i][i2])
						end
						cardata[i][i2] = nil
					end
				end
			end
			
			if cardata[i] then
				cardata[i] = nil
			end
			
			if carbg[i] then
				destroyElement(carbg[i])
				carbg[i] = nil
			end
		end
		
		guiSetVisible(carinfobg,false)
		showCursor(false)
		
		lastID = 0
		lastY = 0.02
	end
end)


addEventHandler("displayVehicleInformation",getLocalPlayer(),function(thePlayer,vehslot,clientdata)
	local slot = tonumber(vehslot) -- Converting
	carbg[slot] = guiCreateStaticImage(0.02, lastY, 0.95, 0.39, "Data/field.png", true, carinfoscroll)
	cardata[slot] = {}
	cardata[slot][1] = guiCreateLabel(0.02, 0.39, 0.35, 0.23, tostring(clientdata[1]), true, carbg[slot])
	cardata[slot][2] = guiCreateLabel(0.02, 0.67, 0.35, 0.23, tostring(clientdata[2]), true, carbg[slot])
	cardata[slot][3] = guiCreateLabel(0.62, 0.11, 0.35, 0.23, tostring(clientdata[3]), true, carbg[slot])
	cardata[slot][4] = guiCreateLabel(0.62, 0.39, 0.35, 0.23, tostring(clientdata[4]), true, carbg[slot])
	cardata[slot][5] = guiCreateLabel(0.62, 0.67, 0.35, 0.23, tostring(clientdata[5]), true, carbg[slot])
	cardata[slot][6] = guiCreateLabel(0.40, 0.11, 0.19, 0.23, tostring(clientdata[6]), true, carbg[slot]) -- ID
	cardata[slot][7] = guiCreateLabel(0.02, 0.11, 0.35, 0.23, tostring(clientdata[7]), true, carbg[slot])
	
	for i=1,7 do
		guiSetFont(cardata[slot][i], Font3)
		guiLabelSetHorizontalAlign(cardata[slot][i], "center", true)
		guiLabelSetVerticalAlign(cardata[slot][i], "center")
	end
	
	lastY = lastY + 0.5
	lastID = slot
end)


bindKey ("2", "down",function()
	if isPedInVehicle (localPlayer) then
		triggerServerEvent("insideLock", getLocalPlayer(), getLocalPlayer() )
	else
		triggerServerEvent("everyoneLock", getLocalPlayer(), getLocalPlayer() )
	end
end)


function insideSound(inVeh)
	if inVeh == getLocalPlayer() then
		local soundeghofl = playSound("Data/seda/in.mp3",false)
	end
end
addEvent("lockSoundInside",true)
addEventHandler("lockSoundInside", getLocalPlayer(), insideSound)

function everyoneSound(nearbycar)
	local SoundEveryone = playSound3D("Data/seda/lock.mp3", 0, 0, 0, false)
	attachElements(SoundEveryone, nearbycar)
	setSoundMaxDistance( SoundEveryone, 15 )
end
addEvent("lockSoundEveryone",true)
addEventHandler("lockSoundEveryone", getRootElement(), everyoneSound)
