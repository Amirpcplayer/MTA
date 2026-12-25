SlotBG = {}
Slot = {}
IsSlot = {}
SlotBack = {}
BackSlot = {}
Actions = {}
Amounts = {}
IsItemSlot = {}

notfSys = exports["[4L]Notification"]
sx, sy = guiGetScreenSize()

occupiedGUI = nil
occupiedSlot = nil
occupiedSlot2 = nil
attachedGUI = nil
ActionSlot = nil

ClientTable = {}

-- Fonts
RageFont = guiCreateFont("Fonts/Rage.ttf", 10)
newFont = guiCreateFont("assets/font1.ttf", 10)
----Pannel FInder

local Finder = guiCreateFont("finder/finder.ttf", 31)


local screenW, screenH = guiGetScreenSize()

finderBG = guiCreateStaticImage((screenW - 1025) / 2, (screenH - 369) / 2, 200, 170, "finder/Finder.png", false )
guiSetProperty(finderBG,"Visible","False")
--ClosePanel = guiCreateStaticImage(15,75,170, 40, "Click2.png", false ,finderBG)

function playOpenInv()
	local ClickSound = playSound("Sounds/OpenInv.mp3",false)
	setSoundVolume(ClickSound,1.00)
end

local finderFasele = guiCreateLabel(0.02, 0.1, 1, 0.5, "Fasele:", true, finderBG)
guiSetFont(finderFasele, "default-bold-small")

guiSetProperty(finderBG,"Visible","False")


local mtarget2 = false
local VIsit = false 
addEvent("On",true)
addEventHandler("On",getLocalPlayer(),function(p,t)
	mtarget2 = t
	Visit = true
	guiSetProperty(finderBG,"Visible","True")
end)

addEvent("Off",true)
addEventHandler("Off",getLocalPlayer(),function(p)
	mtarget2 = false
	Visit = false
	
	guiSetProperty(finderBG,"Visible","False")
	
end)




addEventHandler("onClientRender",root,function()
	if mtarget2 then
		if Visit == true then
		
		
		
			fi = guiSetText(finderFasele," "..math.floor(getDistanceBetweenPoints3D(Vector3(getElementPosition(getLocalPlayer())),Vector3(getElementPosition(mtarget2)))))

        	guiSetFont(finderFasele,Finder)
		
			
		end
		
	end
end)

addEventHandler("onClientGUIClick",root,function()

	if source == ClosePanel then 

		guiSetProperty(finderBG,"Visible","False")

	end

end)




function isEventHandlerAdded( sEventName, pElementAttachedTo, func )
    if type( sEventName ) == 'string' and isElement( pElementAttachedTo ) and type( func ) == 'function' then
        local aAttachedFunctions = getEventHandlers( sEventName, pElementAttachedTo )
        if type( aAttachedFunctions ) == 'table' and #aAttachedFunctions > 0 then
            for i, v in ipairs( aAttachedFunctions ) do
                if v == func then
                    return true
                end
            end
        end
    end
    return false
end
local font1 = guiCreateFont("assets/IRANSans.ttf",34)

InventoryBG = guiCreateStaticImage(sx*0.132, sy*0.225, 1250, 700, "assets/bg.png", false)
BgUp = guiCreateStaticImage(sx*0.315, sy*0.09, sx*0.35, sy*0.125, "assets/bgup.png", false)
BB = guiCreateLabel(0.25, 0.3, 0.825, 0.5,"Inventory",true,BgUp)
guiLabelSetColor(BB,255,170,0)
guiSetFont(BB,font1)


--guiSetAlpha(InventoryBG,0)
--SlotBG[1] = guiCreateStaticImage(0.23, 0.01, 0.0825, 0.15, "assets/Item.png", true, InventoryBG)
--SlotBG[1] = guiCreateStaticImage(sx*0.2525, sy*0.009, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[1] = guiCreateStaticImage(sx*0.18, sy*0.0075, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[2] = guiCreateStaticImage(sx*0.2525, sy*0.0075, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[3] = guiCreateStaticImage(sx*0.325, sy*0.0075, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[4] = guiCreateStaticImage(sx*0.3975, sy*0.0075, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[5] = guiCreateStaticImage(sx*0.47, sy*0.0075, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)

SlotBG[6] = guiCreateStaticImage(sx*0.18, sy*0.1375, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[7] = guiCreateStaticImage(sx*0.2525, sy*0.1375, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[8] = guiCreateStaticImage(sx*0.325, sy*0.1375, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[9] = guiCreateStaticImage(sx*0.3975, sy*0.1375, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[10] = guiCreateStaticImage(sx*0.47, sy*0.1375, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)

SlotBG[11] = guiCreateStaticImage(sx*0.18, sy*0.2675, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[12] = guiCreateStaticImage(sx*0.2525, sy*0.2675, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[13] = guiCreateStaticImage(sx*0.325, sy*0.2675, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[14] = guiCreateStaticImage(sx*0.3975, sy*0.2675, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[15] = guiCreateStaticImage(sx*0.47, sy*0.2675, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)

SlotBG[16] = guiCreateStaticImage(sx*0.18, sy*0.3975, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[17] = guiCreateStaticImage(sx*0.2525, sy*0.3975, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[18] = guiCreateStaticImage(sx*0.325, sy*0.3975, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[19] = guiCreateStaticImage(sx*0.3975, sy*0.3975, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)
SlotBG[20] = guiCreateStaticImage(sx*0.47, sy*0.3975, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)

SlotBG[21] = guiCreateStaticImage(sx*0.325, sy*0.5275, sx*0.0645, sy*0.1172, "assets/Item.png", false, InventoryBG)

Slot[1] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[1])
Slot[2] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[2])
Slot[3] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[3])
Slot[4] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[4])
Slot[5] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[5])    
Slot[6] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[6])    
Slot[7] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[7])    
Slot[8] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[8])
Slot[9] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[9])
Slot[10] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[10])
Slot[11] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[11])
Slot[12] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[12])
Slot[13] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[13])
Slot[14] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[14])
Slot[15] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[15])    
Slot[16] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[16])
Slot[17] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[17])
Slot[18] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[18])
Slot[19] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[19])
Slot[20] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[20])
Slot[21] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.75, 0.75, "Items/0.png", true, SlotBG[21])


--ss = guiCreateLabel(0.50, 0.50, 0.20, 0.20, "1", true,SlotBG[1])
--Amounts[1] = guiCreateLabel(-0.29, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[1] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[1])
Amounts[2] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[2])
Amounts[3] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[3])
Amounts[4] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[4])
Amounts[5] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[5])
Amounts[6] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[6])
Amounts[7] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[7])
Amounts[8] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[8])
Amounts[9] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[9])
Amounts[10] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[10])
Amounts[11] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[11])
Amounts[12] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[12])
Amounts[13] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[13])
Amounts[14] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[14])
Amounts[15] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[15])
Amounts[16] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[16])
Amounts[17] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[17])
Amounts[18] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[18])
Amounts[19] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[19])
Amounts[20] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[20])
Amounts[21] = guiCreateLabel(0.77, 0.815, 0.2, 0.1, "", true, SlotBG[21])
--[[Amounts[2] = guiCreateLabel(-0.17, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[3] = guiCreateLabel(-0.05, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[4] = guiCreateLabel(0.07, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[5] = guiCreateLabel(0.19, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[6] = guiCreateLabel(0.31, 0.16, 0.9, 0.20, "", true, InventoryBG)
Amounts[7] = guiCreateLabel(0.43, 0.16, 0.9, 0.20, "", true, InventoryBG)

Amounts[8] = guiCreateLabel(-0.29, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[9] = guiCreateLabel(-0.17, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[10] = guiCreateLabel(-0.05, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[11] = guiCreateLabel(0.07, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[12] = guiCreateLabel(0.19, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[13] = guiCreateLabel(0.31, 0.40, 0.9, 0.20, "", true, InventoryBG)
Amounts[14] = guiCreateLabel(0.43, 0.40, 0.9, 0.20, "", true, InventoryBG)

Amounts[15] = guiCreateLabel(-0.29, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[16] = guiCreateLabel(-0.17, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[17] = guiCreateLabel(-0.05, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[18] = guiCreateLabel(0.07, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[19] = guiCreateLabel(0.19, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[20] = guiCreateLabel(0.31, 0.64, 0.9, 0.20, "", true, InventoryBG)
Amounts[21] = guiCreateLabel(0.43, 0.64, 0.9, 0.20, "", true, InventoryBG)]]

for i=1,21 do
	guiSetFont(Amounts[i], newFont)
	guiLabelSetHorizontalAlign(Amounts[i], "center")
end

ActionsBG = guiCreateStaticImage(0.36, 0.39, 0.08, 0.145, "Items/0.png", true)

UseItemx = guiCreateButton(0.00, 0.03, 1.00, 0.31, "Use", true, ActionsBG)
DropItemx = guiCreateButton(0.00, 0.335, 1.00, 0.31, "Drop", true, ActionsBG)
DeleteItemx = guiCreateButton(0.00, 0.64, 1.00, 0.31, "Delete", true, ActionsBG)

guiSetFont(UseItemx,guiCreateFont("assets/IRANSans.ttf", 12))
guiSetProperty(UseItemx, "NormalTextColour", "FF00FF00")    

guiSetFont(DropItemx,guiCreateFont("assets/IRANSans.ttf", 12))
guiSetProperty(DropItemx, "NormalTextColour", "FFFFFF00")

guiSetFont(DeleteItemx,guiCreateFont("assets/IRANSans.ttf", 12))
guiSetProperty(DeleteItemx, "NormalTextColour", "FFFF0000") 

function RefreshPanel()
	for i=1,21 do
		if SlotBG[i] then
			IsSlot[SlotBG[i]] = i
			BackSlot[SlotBG[i]] = Slot[i]
			guiSetProperty(BackSlot[SlotBG[i]],"AlwaysOnTop","True")
		end
		if Slot[i] then
			IsSlot[Slot[i]] = i
			SlotBack[Slot[i]] = SlotBG[i]
			guiSetProperty(Slot[i],"AlwaysOnTop","True")
			IsItemSlot[Slot[i]] = i
		end
	end
end

guiSetVisible(BB,false)
guiSetProperty(InventoryBG,"Visible","False")
guiSetProperty(BgUp,"Visible","False")
guiSetProperty(ActionsBG,"Visible","False")

spamtimer = {}


addEventHandler("onClientMouseEnter", getRootElement(), function()
	if IsSlot[source] then
		if SlotBack[source] then
			guiStaticImageLoadImage(SlotBack[source], "assets/Green.png")
			guiStaticImageLoadImage(source, "Items/"..items[IsSlot[source]]..".png")
			if not attachedGUI then
				occupiedSlot = tonumber(IsSlot[source])
				occupiedGUI = source
				--outputChatBox("Slot: "..occupiedSlot.."")
			end
		else
			guiStaticImageLoadImage(source, "assets/Green.png")
			guiStaticImageLoadImage(BackSlot[source], "Items/"..items[IsSlot[source]]..".png")
			occupiedGUI = BackSlot[source]
			if not attachedGUI then
				occupiedSlot = tonumber(IsSlot[source])
				occupiedGUI = source
				--outputChatBox("Slot: "..occupiedSlot.."")
			end
		end
	end
end)
	
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if IsSlot[source] then
		if SlotBack[source] then
			guiStaticImageLoadImage(SlotBack[source], "assets/Item.png")
			guiStaticImageLoadImage(source, "Items/"..items[IsSlot[source]]..".png")
			if not attachedGUI then
				occupiedGUI = nil
			end
			--occupiedSlot = nil
		else
			guiStaticImageLoadImage(source, "assets/Item.png")
			guiStaticImageLoadImage(BackSlot[source], "Items/"..items[IsSlot[source]]..".png")
			if not attachedGUI then
				occupiedGUI = nil
			end
			--occupiedSlot = nil
		end
	end
	
	if source == InventoryBG then
		guiSetProperty(ActionsBG,"Visible","False")
	end
end)

addEvent("ShowInventoryForPlayer",true)
addEventHandler("ShowInventoryForPlayer",getLocalPlayer(),function(thePlayer,InventoryData,ShowMode)
	if ( thePlayer == getLocalPlayer() ) then
		if ShowMode == 1 then
			LoadPlayerInventory(thePlayer,InventoryData)
		else
			guiSetProperty(InventoryBG,"Visible","True")
			guiSetProperty(BgUp,"Visible","True")
			guiSetProperty(BB,"Visible","True")
			guiSetVisible(BB,true)
			showCursor(true)
			LoadPlayerInventory(thePlayer,InventoryData)
		end
		RefreshPanel()
	end
end)

items = {}

function LoadPlayerInventory(thePlayer,InvTable)
	for i=1,21 do
		if Slot[i] then
			guiStaticImageLoadImage(Slot[i], "Items/"..InvTable[thePlayer][i]["Item"]..".png")
			guiSetProperty(Slot[i],"AlwaysOnTop","True")
			items[i] = InvTable[thePlayer][i]["Item"]
			if tonumber(InvTable[thePlayer][i]["Item"]) >= 1 then
				guiSetPosition(Slot[i],0.05,0.05,true)
				guiSetSize(Slot[i],0.9,0.9,true)
			end
			
			for i=1,21 do
				if Amounts[i] then
					guiSetProperty(Amounts[i],"Visible","False")
					if InvTable[thePlayer][i]["Item"] >= 1 then
						guiSetProperty(Amounts[i],"Visible","True")
						guiSetText(Amounts[i],InvTable[thePlayer][i]["Amount"])
					end
				end
			end
			
			ClientTable = InvTable
			TPlayer = thePlayer
		end
	end
end

Gens = {
	[39] = {"DVD",2000},
	[40] = {"Gold",4000},
	[41] = {"Shamshir",950},
	[42] = {"Einak",1044},
	[43] = {"Spray",1500},
	[44] = {"Khodkar",1333},
	[45] = {"Dampai",700},
	[46] = {"Shishe Shir",1750},
	[47] = {"Pich",1900},
	[48] = {"Achar",1100},
	[49] = {"Ahan",850},
}

addEventHandler("onClientGUIClick",getRootElement(),function(button)
	if button == "right" then
		guiSetProperty(ActionsBG,"Visible","False")
		if IsItemSlot[source] then
			if tonumber(items[IsItemSlot[source]]) >= 1 then
				if not attachedGUI then
					local x,y = getCursorPosition()
					guiSetProperty(ActionsBG,"Visible","True")
					guiSetPosition(ActionsBG,x,y+-0.085,true)
					guiSetProperty(ActionsBG,"AlwaysOnTop","True")
					ActionSlot = IsSlot[source]
					guiSetText(UseItemx,"Use")
					if fishes[ClientTable[TPlayer][tonumber(ActionSlot)]["Item"]] then
						guiSetText(UseItemx,"Sell")
					elseif Gens[ClientTable[TPlayer][tonumber(ActionSlot)]["Item"]] then
						guiSetText(UseItemx,"Forosh")
					end
				end
			end
		end
	else
		if source == DropItemx then -- #DROP
			triggerServerEvent("RequestDropItem",getLocalPlayer(),getLocalPlayer(),ActionSlot)
			guiSetProperty(ActionsBG,"Visible","False")
		elseif source == DeleteItemx then
			triggerServerEvent("RequestDeleteItem",getLocalPlayer(),getLocalPlayer(),ActionSlot)
			guiSetProperty(ActionsBG,"Visible","False")
		elseif source == UseItemx then -- #USE
			if guiGetText(UseItemx) == "Use" then
				triggerServerEvent("RequestUseItem",getLocalPlayer(),getLocalPlayer(),ActionSlot)
			elseif guiGetText(UseItemx) == "Sell" then
				triggerServerEvent("RequestSellItem",getLocalPlayer(),getLocalPlayer(),ActionSlot)
			elseif guiGetText(UseItemx) == "Forosh" then
				triggerServerEvent("RequestSellGens",getLocalPlayer(),getLocalPlayer(),ActionSlot)
			end
			guiSetProperty(ActionsBG,"Visible","False")
		else
			guiSetProperty(ActionsBG,"Visible","False")
			
		end
	end
end)


bindKey("mouse1","down",function()
	if occupiedGUI then
		if occupiedSlot then
			if tonumber(occupiedSlot) >= 1 then
				if tonumber(items[occupiedSlot]) >= 1 then
					guiSetProperty(Slot[occupiedSlot],"Visible","False")
					
					Slot[occupiedSlot] = guiCreateStaticImage(sx*0.0, sy*0.0, 0.06, 0.1, "Items/"..tostring(items[occupiedSlot])..".png", true)
					attachedGUI = Slot[occupiedSlot]
					guiSetProperty(Slot[occupiedSlot],"AlwaysOnTop","True")
				end
			end
		end
	end
end)
local x,y = guiGetScreenSize()
bindKey("F2","down",function()
	if not spamtimer[getLocalPlayer()] then
		if guiGetProperty(InventoryBG,"Visible") == "False" and guiGetProperty(BgUp,"Visible") == "False" then
			spamtimer[getLocalPlayer()] = setTimer(function()
				spamtimer[getLocalPlayer()] = nil
			end,1500,1)
			triggerServerEvent("RequestShowInventory",getLocalPlayer(),getLocalPlayer())
			triggerServerEvent("BazKonPanelInv",getLocalPlayer(),getLocalPlayer())
			--local ThisShe = exports.blur_box:createBlurBox(0,0,x,y,255,255,255,255,false)
			occupiedGUI = nil
			occupiedSlot = nil
			attachedGUI = nil
			playOpenInv()
			setElementData(getLocalPlayer(),"disAll",true)
			showChat(not getElementData(getLocalPlayer(),"disAll"))
			if getElementData(getLocalPlayer(),"disAll") == false then
				setPlayerHudComponentVisible("radar", true)
			else
				setPlayerHudComponentVisible("radar", false)
			end
		else
			spamtimer[getLocalPlayer()] = setTimer(function()
				spamtimer[getLocalPlayer()] = nil
			end,1500,1)
			setElementData(getLocalPlayer(),"disAll",false)
			showChat(not getElementData(getLocalPlayer(),"disAll"))
			if getElementData(getLocalPlayer(),"disAll") == false then
				setPlayerHudComponentVisible("radar", true)
			else
				setPlayerHudComponentVisible("radar", false)
			end
			
			showCursor(false)
			guiSetProperty(InventoryBG,"Visible","False")
			guiSetProperty(BgUp,"Visible","False")
			guiSetVisible(BB,false)
			--exports.blur_box:destroyBlurBox(ThisShe)
			if occupiedGUI and attachedGUI then
				bekanAzJa()
			end
		end
	end
end)

function bekanAzJa()
	if occupiedGUI and attachedGUI then
		occupiedGUI = nil
	end
	if attachedGUI and isElement(attachedGUI) then guiSetVisible(attachedGUI,false) end
end


bindKey("mouse1","up",function()
	if occupiedGUI then
		if attachedGUI then
			local xxx,yyy = guiGetPosition(Slot[occupiedSlot],true)
			guiSetProperty(Slot[occupiedSlot],"Visible","False")
			if xxx >= 0.21 and xxx <= 0.24 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 1
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")		
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.29 and xxx <= 0.33 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 2
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")		
					
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.37 and xxx <= 0.41 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 3
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")		
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.46 and xxx <= 0.49 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 4
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")	
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.54 and xxx <= 0.58 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 5
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")	
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.62 and xxx <= 0.66 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 6
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")	
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			elseif xxx >= 0.71 and xxx <= 0.75 and yyy >= 0.49 and yyy <= 0.58 then
				occupiedSlot2 = 7
				if tonumber(items[occupiedSlot2]) == 0 then
					attachedGUI = nil
					guiSetProperty(Slot[occupiedSlot2],"Visible","False")
					items[occupiedSlot2] = items[occupiedSlot]
					items[occupiedSlot] = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/0.png", true,SlotBG[occupiedSlot])
					Slot[occupiedSlot2] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot2])
					
					ClientTable[TPlayer][occupiedSlot2]["Item"] = ClientTable[TPlayer][occupiedSlot]["Item"]
					ClientTable[TPlayer][occupiedSlot2]["Amount"] = ClientTable[TPlayer][occupiedSlot]["Amount"]
					
					ClientTable[TPlayer][occupiedSlot]["Item"] = 0
					ClientTable[TPlayer][occupiedSlot]["Amount"] = 0
					
					LoadPlayerInventory(TPlayer,ClientTable)
					
					triggerServerEvent("updateInventorySlot",getLocalPlayer(),getLocalPlayer(),occupiedSlot,occupiedSlot2,items[occupiedSlot],items[occupiedSlot2])
					
					guiSetProperty(Slot[occupiedSlot2],"AlwaysOnTop","True")	
				else
					attachedGUI = nil
					occupiedSlot2 = 0
					Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
					bekanAzJa()
				end
			else
				Slot[occupiedSlot] = guiCreateStaticImage(0.05, 0.05, 0.9, 0.9, "Items/"..tostring(items[occupiedSlot])..".png", true,SlotBG[occupiedSlot])
				bekanAzJa()
				occupiedSlot2 = 0
				attachedGUI = nil
				occupiedGUI = nil
				occupiedSlot = 0
			end
			bekanAzJa()
			RefreshPanel()
		end
	end
end)

LastColor = 0

addEventHandler("onClientRender",root,function()
	if attachedGUI then
		if isCursorShowing() then
			local x,y = getCursorPosition()
			guiSetPosition(attachedGUI,x-0.05,y-0.05,true)
		end
	end
	
	LastColor = LastColor + 1

	if LastColor >= 100 then
		LastColor = 0
	end
	for i=1,21 do
		if Amounts[i] then
			if LastColor >= 0 and LastColor <= 50 then
				guiLabelSetColor(Amounts[i], 255,255,255)  
			elseif LastColor >= 51 and LastColor <= 100 then
				guiLabelSetColor(Amounts[i], 255,170,0)  
			end
		end
	end
end)


addEvent("createEffectForMe",true)
addEventHandler("createEffectForMe",getRootElement(),function(thePlayer,x,y,z,forki)
	if forki == "box" then
		createEffect("explosion_large", x,y,z, 0, 0, 0)
	end
end)

pSound = {}

addEvent("playRingtone",true)
addEventHandler("playRingtone",getRootElement(),function(thePlayer,ringID)
	if pSound[thePlayer] then
		if isElement(pSound[thePlayer]) then
			stopSound(pSound[thePlayer])
			pSound[thePlayer] = nil
		end
	end	
	pSound[thePlayer] = playSound3D("Sounds/Ring"..ringID..".mp3",0,0,0,true)
	setSoundMaxDistance(pSound[thePlayer],15)
	attachElements(pSound[thePlayer],thePlayer)
	setSoundVolume(pSound[thePlayer],0.8)
end)

function OpenInv(root)
	if ( root == getLocalPlayer() ) then
		playSound("sound/OpenInv.mp3",false)
	end
end
addEvent("OpenInv",true)
addEventHandler("OpenInv", root, OpenInv)

addEvent("stopRingtone",true)
addEventHandler("stopRingtone",getRootElement(),function(thePlayer)
	if pSound[thePlayer] then
		if isElement(pSound[thePlayer]) then
			stopSound(pSound[thePlayer])
			pSound[thePlayer] = nil
		end
	end
end)

local anim = nil 
local anim = engineLoadIFP ("assets/animations.ifp", "fishanimifp")
txd =engineLoadTXD("assets/1246.txd")
engineImportTXD(txd,1246)
dff = engineLoadDFF("assets/1246.dff")
engineReplaceModel(dff,1246)
function syncAnimationClient (ped,animation,tiempo,repetir,mover,interrumpible)
if (type(animation) ~= "string" or type(tiempo) ~= "number" or type(repetir) ~= "boolean" or type(mover) ~= "boolean" or type(interrumpible) ~= "boolean") then return false end
	if isElement(ped) then
		if animation == "fish1" or animation == "fish2" or animation == "fish3" or animation == "fish4" or animation == "fish5" 
		or animation == "fish6" or animation == "fish7" or animation == "fish8" or animation == "fish9" or animation == "fish10"
		or animation == "fish11" or animation == "fish12" or animation == "fish13" then
			for i = 1,3 do
				setPedAnimation(ped, "fishanimifp", animation, tiempo, repetir, mover, interrumpible)
				if tiempo > 1 then
					setTimer(setPedAnimation,tiempo,1,ped,false)
					setTimer(setPedAnimation,tiempo+100,1,ped,false)
				end
			end
		end
	end
end
addEvent("fishing:syncAnimation",true)
addEventHandler("fishing:syncAnimation",getRootElement(),syncAnimationClient)

fishWindow = guiCreateWindow(0.22, 0.16, 0.55, 0.69, "Fishing", true)
guiWindowSetMovable(fishWindow, false)
guiWindowSetSizable(fishWindow, false)
guiSetAlpha(fishWindow, 1.00)

fishIcon = guiCreateStaticImage(0.01, 0.22, 0.13, 0.19, "Items/32.png", true, fishWindow)
fishCircle = guiCreateStaticImage(0.37, 0.14, 0.27, 0.32, "assets/fish1.png", true, fishWindow)
fishCancel = guiCreateButton(0.02, 0.89, 0.12, 0.08, "Cancel", true, fishWindow)
local font0_font1 = guiCreateFont("assets/font1.ttf", 10)
guiSetFont(fishCancel, font0_font1)
guiSetProperty(fishCancel, "NormalTextColour", "FFFF0000")
fishBtn = guiCreateLabel(0.41, 0.53, 0.18, 0.24, "K", true, fishWindow)
local font1_font1 = guiCreateFont("assets/font1.ttf", 61)
guiSetFont(fishBtn, font1_font1)
guiLabelSetHorizontalAlign(fishBtn, "center", false)
guiLabelSetVerticalAlign(fishBtn, "center")


guiSetVisible(fishWindow,false)

fishes = {
	[4] = {"Mahie Sefid",0.005,1100},
	[30] = {"Khaviar",0.009,16000},
	[31] = {"Mahie Ghermez",0.009,1000},
	[32] = {"Mahie Kapoor",0.007,1200},
	[33] = {"Ghezel Ala",0.005,7000},
	[34] = {"Mahie Oscar",0.007,2000},
	[35] = {"Meygoo",0.007,14000},
	[36] = {"Setare Daryaei",0.009,5000},
	
}

fishRounds = 0
myFish = 0

addEvent("toggleFishingWindow",true)
addEventHandler("toggleFishingWindow",getLocalPlayer(),function(p,booling,randomkey,fishid)
	guiSetVisible(fishWindow,booling)
	showCursor(booling)
	
	fishingMovingFrq = fishes[fishid][2]
	myFish = tonumber(fishid)
	guiStaticImageLoadImage(fishIcon,"Items/"..fishid..".png")
	
	guiSetPosition(fishIcon,0.01, 0.22,true)
	
	if randomkey then
		nowKey = randomkey
		guiSetText(fishBtn,nowKey)
		for i,v in ipairs({"K","J","K","O","N","B","H","G","U"}) do
			unbindKey(v,"down",doFishing)
		end
		
		bindKey(nowKey,"down",doFishing)
	end
	
	if booling == true then
		startFishing()
	end
end)


function startFishing()
	addEventHandler("onClientRender",root,iconBecomingRight)
end
 -- 0.386 - 0.495
fishingMovingFrq = 0.05

function doFishing()
	local X,Y = guiGetPosition(fishIcon,true)
	if isEventHandlerAdded("onClientRender",root,iconBecomingRight) then
		removeEventHandler("onClientRender",root,iconBecomingRight)
	end
	
	if isEventHandlerAdded("onClientRender",root,iconBecomingLeft) then
		removeEventHandler("onClientRender",root,iconBecomingLeft)
	end
	
	if X >= 0.386 and X <= 0.495 then
		if isEventHandlerAdded("onClientRender",root,iconBecomingRight) then
			removeEventHandler("onClientRender",root,iconBecomingRight)
		end
		
		if isEventHandlerAdded("onClientRender",root,iconBecomingLeft) then
			removeEventHandler("onClientRender",root,iconBecomingLeft)
		end
		
		triggerServerEvent("onFishingWin",getLocalPlayer(),getLocalPlayer(),myFish)
		
		guiSetVisible(fishWindow,false)
		showCursor(false)
		
		fishingMovingFrq = 00

		nowKey = 0
		for i,v in ipairs({"K","J","K","O","N","B","H","G","U"}) do
			unbindKey(v,"down",doFishing)
		end
		
		fishRounds = 0
		
		setPedAnimation(getLocalPlayer())
	else
		if isEventHandlerAdded("onClientRender",root,iconBecomingRight) then
			removeEventHandler("onClientRender",root,iconBecomingRight)
		end
		
		if isEventHandlerAdded("onClientRender",root,iconBecomingLeft) then
			removeEventHandler("onClientRender",root,iconBecomingLeft)
		end
		
		triggerServerEvent("onFishingLoose",getLocalPlayer(),getLocalPlayer(),2)
		
		guiSetVisible(fishWindow,false)
		showCursor(false)
		
		fishingMovingFrq = 00

		nowKey = 0
		for i,v in ipairs({"K","J","K","O","N","B","H","G","U"}) do
			unbindKey(v,"down",doFishing)
		end
		
		fishRounds = 0
		
		setPedAnimation(getLocalPlayer())
	end
end

function iconBecomingRight()
	local x,y = guiGetPosition(fishIcon,true)
	guiSetPosition(fishIcon,x+fishingMovingFrq,y,true)
	
	if x+0.01 >= 0.8 then -- 0.8
		removeEventHandler("onClientRender",root,iconBecomingRight)
		addEventHandler("onClientRender",root,iconBecomingLeft)
	end
end

function iconBecomingLeft()
	local x,y = guiGetPosition(fishIcon,true)
	guiSetPosition(fishIcon,x-fishingMovingFrq,y,true)
	
	if x+0.01 <= 0.05 then -- 0.05
		fishRounds = fishRounds + 1
		
		if fishRounds >= 8 then
			if isEventHandlerAdded("onClientRender",root,iconBecomingRight) then
				removeEventHandler("onClientRender",root,iconBecomingRight)
			end
			
			if isEventHandlerAdded("onClientRender",root,iconBecomingLeft) then
				removeEventHandler("onClientRender",root,iconBecomingLeft)
			end
			
			triggerServerEvent("onFishingLoose",getLocalPlayer(),getLocalPlayer(),1)
			
			guiSetVisible(fishWindow,false)
			showCursor(false)
			
			fishingMovingFrq = 00

			nowKey = 0
			for i,v in ipairs({"K","J","K","O","N","B","H","G","U"}) do
				unbindKey(v,"down",doFishing)
			end
			
			fishRounds = 0
			
			setPedAnimation(getLocalPlayer())
		else
			addEventHandler("onClientRender",root,iconBecomingRight)
			removeEventHandler("onClientRender",root,iconBecomingLeft)
		end
	end
end

myFishingSound = {}

addEvent("takeoffFishingRod", true)
addEventHandler("takeoffFishingRod", getRootElement(), function(thePlayer)
	if myFishingSound[thePlayer] then
		if isElement(myFishingSound[thePlayer]) then
			stopSound(myFishingSound[thePlayer])
		end
		myFishingSound[thePlayer] = nil
	end
    myFishingSound[thePlayer] = playSound3D("assets/1.mp3", 0, 0, 0, false)
    setSoundMaxDistance(myFishingSound[thePlayer], 20)
    attachElements(myFishingSound[thePlayer], thePlayer)
end)

addEvent("fishingAFishSound", true)
addEventHandler("fishingAFishSound", getRootElement(), function(thePlayer)
	if myFishingSound[thePlayer] then
		if isElement(myFishingSound[thePlayer]) then
			stopSound(myFishingSound[thePlayer])
		end
		myFishingSound[thePlayer] = nil
	end
    myFishingSound[thePlayer] = playSound3D("assets/2.mp3", 0, 0, 0, true)
    setSoundMaxDistance(myFishingSound[thePlayer], 20)
    attachElements(myFishingSound[thePlayer], thePlayer)
end)

addEvent("stopFishingSound",true)
addEventHandler("stopFishingSound",getRootElement(),function(thePlayer)
	if myFishingSound[thePlayer] then
		if isElement(myFishingSound[thePlayer]) then
			stopSound(myFishingSound[thePlayer])
			myFishingSound[thePlayer] = nil
		end
	end
end)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == fishCancel then
		if isEventHandlerAdded("onClientRender",root,iconBecomingRight) then
			removeEventHandler("onClientRender",root,iconBecomingRight)
		end
		
		if isEventHandlerAdded("onClientRender",root,iconBecomingLeft) then
			removeEventHandler("onClientRender",root,iconBecomingLeft)
		end
		
		triggerServerEvent("onFishingLoose",getLocalPlayer(),getLocalPlayer(),0)
		
		guiSetVisible(fishWindow,false)
		showCursor(false)
		
		fishingMovingFrq = 00

		nowKey = 0
		for i,v in ipairs({"K","J","K","O","N","B","H","G","U"}) do
			unbindKey(v,"down",doFishing)
		end
		
		fishRounds = 0
		
		setPedAnimation(getLocalPlayer())
	end
end)
is = {}

addEvent("playItemSound",true)
addEventHandler("playItemSound",getRootElement(),function(thePlayer,itemid)
	if is[thePlayer] then
		if isElement(is[thePlayer]) then
			stopSound(is[thePlayer])
		end
		is[thePlayer] = nil
	end
	
	is[thePlayer] = playSound3D("itemsound/"..itemid..".mp3",0,0,0,false)
	setSoundVolume(is[thePlayer],2.00)
	setSoundMaxDistance(is[thePlayer],80)
	attachElements(is[thePlayer],thePlayer)
end)


function weaponSyncer(wep, ammo, clip, px, py, pz, car)
	if wep and px and py and pz and car then
		if getElementType(car) then
		if not getElementType(car) == "ped" then
			triggerServerEvent("syncWeaponItem", resourceRoot, source,wep,px, py, pz, car)
		end
	end
	end
end
addEventHandler ("onClientPlayerWeaponFire", getRootElement(), weaponSyncer)




monitor1 = guiCreateStaticImage(0.16, 0.08, 0.70, 0.85, "assets/monitor.png", true)
monitorbg = guiCreateStaticImage(0.09, 0.055, 0.82, 0.69, "assets/bg2.png", true, monitor1)
monitortabs = guiCreateTabPanel(0.01, 0.01, 0.98, 0.97, true, monitorbg)
Credits2 = guiCreateTab("Kharide Sharj", monitortabs)
creditscroll = guiCreateScrollPane(0.02, 0.01, 1.00, 1.00, true, Credits2)
closebtn = guiCreateButton(0.02, 0.95, 0.12, 0.09, "Bastan", true, creditscroll)
guiSetFont(closebtn, "default-bold-small")
guiSetProperty(closebtn, "NormalTextColour", "FFFF0000")
kharidbtn = guiCreateButton(0.15, 0.95, 0.12, 0.09, "Kharid", true, creditscroll)
guiSetFont(kharidbtn, "default-bold-small")
guiSetProperty(kharidbtn, "NormalTextColour", "FF10EF5E")
daryaftcode = guiCreateButton(0.28, 0.95, 0.19, 0.09, "Daryaft Code", true, creditscroll)
guiSetFont(daryaftcode, "default-bold-small")
guiSetProperty(daryaftcode, "NormalTextColour", "FF10EF5E")
sharjbox = guiCreateComboBox(0.02, 0.1, 0.27, 0.44, "Entekhabe Sharj", true, creditscroll)

sharjList = {[0] = 2000,[1] = 5000,[2] = 8000,[3] = 10000,[4] = 50000,[5] = 100000}

for i=0,#sharjList do
	guiComboBoxAddItem(sharjbox, "$"..sharjList[i].."")
end


yourcredit = guiCreateLabel(0.02, 0.80, 0.60, 0.08, "Mojoodie Shoma: $0", true, creditscroll) 

guiSetVisible(monitor1,false)

addEvent("toggleMokhaberatPage",true)
addEventHandler("toggleMokhaberatPage",getLocalPlayer(),function(thePlayer,booling,credit2)
	guiSetVisible(monitor1,booling)
	showCursor(booling)
	guiSetText(yourcredit,"Mojoodie Shoma : $"..credit2.."")
	guiComboBoxSetSelected(sharjbox,-1)
end)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == kharidbtn then
		local wish = tonumber(guiComboBoxGetSelected(sharjbox))
		if wish >= 0 then
			triggerServerEvent("requestbuysharj",getLocalPlayer(),getLocalPlayer(),sharjList[wish])
		else
			notfSys:addNotification("Lotfan yek Gozine ra Entekhab Namaeid!","warning")
		end
	elseif source == daryaftcode then
		local wish = tonumber(guiComboBoxGetSelected(sharjbox))
		if wish >= 0 then
			triggerServerEvent("requestsharjcode",getLocalPlayer(),getLocalPlayer(),sharjList[wish])
		else
			notfSys:addNotification("Lotfan yek Gozine ra Entekhab Namaeid!","warning")
		end
	elseif source == closebtn then
		guiSetVisible(monitor1,false)
		showCursor(false)
	end
end)




ccbg = guiCreateWindow(0.35, 0.32, 0.30, 0.32, "Credit Code", true)
guiWindowSetMovable(ccbg, false)
guiWindowSetSizable(ccbg, false)
guiSetAlpha(ccbg, 1.00)

cclabel = guiCreateLabel(0.05, 0.14, 0.90, 0.22, "Code Sharje Khod ra Dar Kadre Zir Vared Konid!", true, ccbg)
guiLabelSetHorizontalAlign(cclabel, "center", false)
guiLabelSetVerticalAlign(cclabel, "center")
ccedit = guiCreateEdit(0.16, 0.41, 0.68, 0.12, "", true, ccbg)
ccsubmit = guiCreateButton(0.18, 0.57, 0.20, 0.12, "Submit", true, ccbg)
cccancel = guiCreateButton(0.62, 0.57, 0.20, 0.12, "Cancel", true, ccbg)

guiSetVisible(ccbg,false)

addEvent("togglesharjpanel",true)
addEventHandler("togglesharjpanel",getLocalPlayer(),function(thePlayer,booling,credit2)
	guiSetVisible(ccbg,booling)
	showCursor(booling)
	guiSetText(ccedit,"")
end)


addEventHandler("onClientGUIClick",getRootElement(),function()
	if source == ccsubmit then
		local wish = tostring(guiGetText(ccedit))
		if #wish >= 1 and not string.find(wish," ") then
			triggerServerEvent("requestusesharj",getLocalPlayer(),getLocalPlayer(),wish)
		else
			notfSys:addNotification("Lotfan yek Code Sahih Vared Namaeid!","warning")
		end
	elseif source == cccancel then
		guiSetVisible(ccbg,false)
		showCursor(false)
	end
end)


-- Ghavasi 


local screenW, screenH = guiGetScreenSize()


GhavasBG = guiCreateStaticImage((screenW - 667) / 2, (screenH - 400) / 2, 700, 500, "files/Ghavasi_BG.png", false)
 

Kandan = guiCreateStaticImage(467,299, 184, 61, "files/Kandan.png", false, GhavasBG)
Pooshidan = guiCreateStaticImage(467,144, 176, 61, "files/Pooshidan.png", false , GhavasBG )
Porkardan = guiCreateStaticImage(467,220, 184, 61, "files/Porkardan.png", false, GhavasBG)
Close = guiCreateStaticImage(625,18, 50, 50, "files/Close.png", false, GhavasBG)
--Oxygen = guiCreateStaticImage(900, 50, 50, 50, "files/Oxygen.png", false)
guiSetProperty(GhavasBG, "Visible", "false")

function ShowGhavasPanelf(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		guiSetProperty(GhavasBG , "Visible", "True")
		showCursor(true)
	end
end
addEvent("ShowGhavasPanel",true)
addEventHandler("ShowGhavasPanel", root, ShowGhavasPanelf)

GhavasBodan = false
OxygenZiad = false
addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == Close then
		guiSetProperty(GhavasBG, "Visible", "False")
		showCursor(false)
	elseif source == Pooshidan then
		if GhavasBodan == false then
			triggerServerEvent("GhavasSho", getLocalPlayer(), getLocalPlayer() )
			triggerServerEvent("setStat", getLocalPlayer(), getLocalPlayer() )
			exports["[4L]Notification"]:addNotification("Shoma Ghavas Shodid!", "success")
			outputChatBox("#cdcdcd[Ghavasi]#ffffff Ba Dokme ((e)) Mitavanid Ashia Ra Az Zir Ab Jam Konid!",255,255,255,true)
        	GhavasBodan = true
			--guiSetProperty(GhavasBG, "Visible", "False")
			--showCursor(false)
		else 
			exports["[4L]Notification"]:addNotification("Shoma Dar Hal'e Hazer Ghavas Hastid!", "error")
		end

    elseif source == Kandan then 
		if GhavasBodan == true then 
			
        	triggerServerEvent("GhavasNSho", getLocalPlayer(), getLocalPlayer() )
			triggerServerEvent("cancelStat", getLocalPlayer(), getLocalPlayer() )
        	GhavasBodan = false
			exports["[4L]Notification"]:addNotification("Shoma Az Ghavasi Kharej Shodid", "success")
			guiSetProperty(GhavasBG, "Visible", "False")
			showCursor(false)
		else 
			exports["[4L]Notification"]:addNotification("Shoma Ke Ghavas Nistid!", "error")
		end
	elseif source == Porkardan then
		if GhavasBodan == true then 
			if OxygenZiad == false then
        		OxygenZiad = true
				exports["[4L]Notification"]:addNotification("Shoma Oxygen Ezafi Be Gheimat $2500 Kharidari Kardid!!", "success")
				takePlayerMoney( 2500)
				outputChatBox("#cdcdcd[Ghavasi]#ffffff Ba Dokme ((c)) Mitavanid Az Kapsol Khod Estefade Konid Ra Az Zir Ab Jam Konid!",255,255,255,true)
				guiSetProperty(GhavasBG, "Visible", "False")
				showCursor(false)
			else 
				exports["[4L]Notification"]:addNotification("Shoma Az Ghabl Oxygen Kharidari Kardid!!", "error")
			end
		else 
			exports["[4L]Notification"]:addNotification("Shoma Ghavas Nistid!", "error")
			
		end

	end

end)

--setElementData(accSys:getPlayerAcc(yaruOnlineHast),"fSkin",0)






function SelfmadeHUD()
    if GhavasBodan == true then
	    local screenX, screenY = guiGetScreenSize()
        local standartX, standartY = 1920, 1080
        local sx, sy = screenX / standartX, screenY / standartY
		
	    oxygene=getPedOxygenLevel(getLocalPlayer())
	    
	    
	
	--if isElementInWater(getLocalPlayer()) then
	--dxDrawRectangle(1400*sx, 80*sy, 300*sx, 50*sy, tocolor(healthColor[1], healthColor[2], healthColor[3], 120),false)--OXYGEN Bar
	    --dxDrawRectangle(500*sx, 800*sy, 300/2430*oxygene, 42*sy, tocolor(0, 200, 200, 200),true)--OXYGEN Progress
		dxDrawRectangle(1630*sx, 1000*sy, 50*sx, 300/-3200*oxygene, tocolor(0, 200, 200, 200),true)
	    dxDrawImage(1605*sx, 600*sy, 160*sx, 418*sy, "Files/Oxygen.png", 0, 0, 0, tocolor(255, 255, 255, 255))
	    --dxDrawText("Oxygen • "..math.floor(oxygene/10).." %", 3450*sx, 92*sy, 100*sx, 15*sy, tocolor(255, 255, 255, 255), 1.50, "default-bold", "center", "top", false, false, true, true, false)
	--end
		
		
	
    end
	
	
end
addEventHandler("onClientRender",root,SelfmadeHUD)



---Oxygen---

function OxygenEzaf(button1 ,press1)
	if (press1) then
		if button1 == "c" then
			if GhavasBodan == true then
				if OxygenZiad == true then
					local maxOxygen = math.floor ( 1000 + getPedStat ( localPlayer, 22 ) * 1.5 + getPedStat ( localPlayer, 225 ) * 1.5 )
					setPedOxygenLevel ( localPlayer, maxOxygen )
					outputChatBox("#ff0000Shoma Oxygen Ezafi Khod Ra Estefade Kardid!", 255,255,255,true)
					OxygenZiad = false
				end
			end 
		end 
	end 
end

addEventHandler("onClientKey",root,OxygenEzaf)
-----------





local tomarkerhastsh1 = false 
local tomarkerhastsh2 = false
local tomarkerhastsh3 = false 
local tomarkerhastsh4 = false 
local tomarkerhastsh5 = false 
local tomarkerhastsh6 = false 
local tomarkerhastsh7 = false 
local tomarkerhastsh8 = false 
local tomarkerhastsh9 = false 
local tomarkerhastsh10 = false 
local tomarkerhastsh11 = false 
local tomarkerhastsh12 = false 
local tomarkerhastsh13 = false 
local tomarkerhastsh14 = false 
local tomarkerhastsh15 = false 
local tomarkerhastsh16 = false 
local tomarkerhastsh17 = false 
local tomarkerhastsh18 = false 
local tomarkerhastsh19 = false 
local tomarkerhastsh20 = false 
local tomarkerhastsh21 = false 
local tomarkerhastsh22 = false 
local tomarkerhastsh23 = false 
local tomarkerhastsh24 = false 
local tomarkerhastsh25 = false 
local tomarkerhastsh26 = false 
local tomarkerhastsh27 = false 
local tomarkerhastsh28 = false 
local tomarkerhastsh29 = false 
local tomarkerhastsh30 = false 
local tomarkerhastsh31 = false 
local tomarkerhastsh32 = false 
local tomarkerhastsh33 = false 
local tomarkerhastsh34 = false 
local tomarkerhastsh35 = false 
local tomarkerhastsh36 = false 
local tomarkerhastsh37 = false 
local tomarkerhastsh38 = false 
local tomarkerhastsh39 = false 
local tomarkerhastsh40 = false 
local tomarkerhastsh41 = false 
local tomarkerhastsh42 = false 
local tomarkerhastsh43 = false 
local tomarkerhastsh44 = false 
local tomarkerhastsh45 = false 
local tomarkerhastsh46 = false 
local tomarkerhastsh47 = false 
local tomarkerhastsh48 = false 
local tomarkerhastsh49 = false 
local tomarkerhastsh50 = false 
local tomarkerhastsh51 = false 




addEvent("LoginMarker1",true)
addEventHandler("LoginMarker1",getLocalPlayer(),function()

 
	tomarkerhastsh1 = true 
end)

addEvent("LeaveMarker1",true)
addEventHandler("LeaveMarker1",getLocalPlayer(),function()

	 
	tomarkerhastsh1 = false 

end)

addEvent("LoginMarker2",true)
addEventHandler("LoginMarker2",getLocalPlayer(),function()

 
	tomarkerhastsh2 = true 
end)

addEvent("LeaveMarker2",true)
addEventHandler("LeaveMarker2",getLocalPlayer(),function()

	 
	tomarkerhastsh2 = false 

end)
---------
addEvent("LoginMarker3",true)
addEventHandler("LoginMarker3",getLocalPlayer(),function()

 
	tomarkerhastsh3 = true 
end)

addEvent("LeaveMarker3",true)
addEventHandler("LeaveMarker3",getLocalPlayer(),function()

	 
	tomarkerhastsh3 = false 

end)

addEvent("LoginMarker4",true)
addEventHandler("LoginMarker4",getLocalPlayer(),function()

 
	tomarkerhastsh4 = true 
end)

addEvent("LeaveMarker4",true)
addEventHandler("LeaveMarker4",getLocalPlayer(),function()

	 
	tomarkerhastsh4 = false 

end)
----------
addEvent("LoginMarker5",true)
addEventHandler("LoginMarker5",getLocalPlayer(),function()

 
	tomarkerhastsh5 = true 
end)

addEvent("LeaveMarker5",true)
addEventHandler("LeaveMarker5",getLocalPlayer(),function()

	 
	tomarkerhastsh5 = false 

end)

addEvent("LoginMarker6",true)
addEventHandler("LoginMarker6",getLocalPlayer(),function()

 
	tomarkerhastsh6 = true 
end)

addEvent("LeaveMarker6",true)
addEventHandler("LeaveMarker6",getLocalPlayer(),function()

	 
	tomarkerhastsh6 = false 

end)
---------
addEvent("LoginMarker7",true)
addEventHandler("LoginMarker7",getLocalPlayer(),function()

 
	tomarkerhastsh7 = true 
end)

addEvent("LeaveMarker7",true)
addEventHandler("LeaveMarker7",getLocalPlayer(),function()

	 
	tomarkerhastsh7 = false 

end)

addEvent("LoginMarker8",true)
addEventHandler("LoginMarker8",getLocalPlayer(),function()

 
	tomarkerhastsh8 = true 
end)

addEvent("LeaveMarker8",true)
addEventHandler("LeaveMarker8",getLocalPlayer(),function()

	 
	tomarkerhastsh8 = false 

end)
----------
addEvent("LoginMarker9",true)
addEventHandler("LoginMarker9",getLocalPlayer(),function()

 
	tomarkerhastsh9 = true 
end)

addEvent("LeaveMarker9",true)
addEventHandler("LeaveMarker9",getLocalPlayer(),function()

	 
	tomarkerhastsh9 = false 

end)

addEvent("LoginMarker10",true)
addEventHandler("LoginMarker10",getLocalPlayer(),function()

 
	tomarkerhastsh10 = true 
end)

addEvent("LeaveMarker10",true)
addEventHandler("LeaveMarker10",getLocalPlayer(),function()

	 
	tomarkerhastsh10 = false 

end)
-----------
addEvent("LoginMarker11",true)
addEventHandler("LoginMarker11",getLocalPlayer(),function()

 
	tomarkerhastsh11 = true 
end)

addEvent("LeaveMarker11",true)
addEventHandler("LeaveMarker11",getLocalPlayer(),function()

	 
	tomarkerhastsh11 = false 

end)

addEvent("LoginMarker12",true)
addEventHandler("LoginMarker12",getLocalPlayer(),function()

 
	tomarkerhastsh12 = true 
end)

addEvent("LeaveMarker12",true)
addEventHandler("LeaveMarker12",getLocalPlayer(),function()

	 
	tomarkerhastsh12 = false 

end)
----------
addEvent("LoginMarker13",true)
addEventHandler("LoginMarker13",getLocalPlayer(),function()

 
	tomarkerhastsh13 = true 
end)

addEvent("LeaveMarker13",true)
addEventHandler("LeaveMarker13",getLocalPlayer(),function()

	 
	tomarkerhastsh13 = false 

end)

addEvent("LoginMarker14",true)
addEventHandler("LoginMarker14",getLocalPlayer(),function()

 
	tomarkerhastsh14 = true 
end)

addEvent("LeaveMarker14",true)
addEventHandler("LeaveMarker14",getLocalPlayer(),function()

	 
	tomarkerhastsh14 = false 

end)
------------
addEvent("LoginMarker15",true)
addEventHandler("LoginMarker15",getLocalPlayer(),function()

 
	tomarkerhastsh15 = true 
end)

addEvent("LeaveMarker15",true)
addEventHandler("LeaveMarker15",getLocalPlayer(),function()

	 
	tomarkerhastsh15 = false 

end)

addEvent("LoginMarker16",true)
addEventHandler("LoginMarker16",getLocalPlayer(),function()

 
	tomarkerhastsh16 = true 
end)

addEvent("LeaveMarker16",true)
addEventHandler("LeaveMarker16",getLocalPlayer(),function()

	 
	tomarkerhastsh16 = false 

end)
-------
addEvent("LoginMarker17",true)
addEventHandler("LoginMarker17",getLocalPlayer(),function()

 
	tomarkerhastsh17 = true 
end)

addEvent("LeaveMarker17",true)
addEventHandler("LeaveMarker17",getLocalPlayer(),function()

	 
	tomarkerhastsh17 = false 

end)

addEvent("LoginMarker18",true)
addEventHandler("LoginMarker18",getLocalPlayer(),function()

 
	tomarkerhastsh18 = true 
end)

addEvent("LeaveMarker18",true)
addEventHandler("LeaveMarker18",getLocalPlayer(),function()

	 
	tomarkerhastsh18 = false 

end)
--------
addEvent("LoginMarker19",true)
addEventHandler("LoginMarker19",getLocalPlayer(),function()

 
	tomarkerhastsh19 = true 
end)

addEvent("LeaveMarker19",true)
addEventHandler("LeaveMarker19",getLocalPlayer(),function()

	 
	tomarkerhastsh19 = false 

end)

addEvent("LoginMarker20",true)
addEventHandler("LoginMarker20",getLocalPlayer(),function()

 
	tomarkerhastsh20 = true 
end)

addEvent("LeaveMarker20",true)
addEventHandler("LeaveMarker20",getLocalPlayer(),function()

	 
	tomarkerhastsh20 = false 

end)
-------
addEvent("LoginMarker21",true)
addEventHandler("LoginMarker21",getLocalPlayer(),function()

 
	tomarkerhastsh21 = true 
end)

addEvent("LeaveMarker21",true)
addEventHandler("LeaveMarker21",getLocalPlayer(),function()

	 
	tomarkerhastsh21 = false 

end)

addEvent("LoginMarker22",true)
addEventHandler("LoginMarker22",getLocalPlayer(),function()

 
	tomarkerhastsh22 = true 
end)

addEvent("LeaveMarker22",true)
addEventHandler("LeaveMarker22",getLocalPlayer(),function()

	 
	tomarkerhastsh22 = false 

end)
----------
addEvent("LoginMarker23",true)
addEventHandler("LoginMarker23",getLocalPlayer(),function()

 
	tomarkerhastsh23 = true 
end)

addEvent("LeaveMarker23",true)
addEventHandler("LeaveMarker23",getLocalPlayer(),function()

	 
	tomarkerhastsh23 = false 

end)

addEvent("LoginMarker24",true)
addEventHandler("LoginMarker24",getLocalPlayer(),function()

 
	tomarkerhastsh24 = true 
end)

addEvent("LeaveMarker24",true)
addEventHandler("LeaveMarker24",getLocalPlayer(),function()

	 
	tomarkerhastsh24 = false 

end)
----------
addEvent("LoginMarker25",true)
addEventHandler("LoginMarker25",getLocalPlayer(),function()

 
	tomarkerhastsh25 = true 
end)

addEvent("LeaveMarker25",true)
addEventHandler("LeaveMarker25",getLocalPlayer(),function()

	 
	tomarkerhastsh25 = false 

end)

addEvent("LoginMarker26",true)
addEventHandler("LoginMarker26",getLocalPlayer(),function()

 
	tomarkerhastsh26 = true 
end)

addEvent("LeaveMarker26",true)
addEventHandler("LeaveMarker26",getLocalPlayer(),function()

	 
	tomarkerhastsh26 = false 

end)
----------
addEvent("LoginMarker27",true)
addEventHandler("LoginMarker27",getLocalPlayer(),function()

 
	tomarkerhastsh27 = true 
end)

addEvent("LeaveMarker27",true)
addEventHandler("LeaveMarker27",getLocalPlayer(),function()

	 
	tomarkerhastsh27 = false 

end)

addEvent("LoginMarker28",true)
addEventHandler("LoginMarker28",getLocalPlayer(),function()

 
	tomarkerhastsh28 = true 
end)

addEvent("LeaveMarker28",true)
addEventHandler("LeaveMarker28",getLocalPlayer(),function()

	 
	tomarkerhastsh28 = false 

end)
------------------
addEvent("LoginMarker29",true)
addEventHandler("LoginMarker29",getLocalPlayer(),function()

 
	tomarkerhastsh29 = true 
end)

addEvent("LeaveMarker29",true)
addEventHandler("LeaveMarker29",getLocalPlayer(),function()

	 
	tomarkerhastsh29 = false 

end)

addEvent("LoginMarker30",true)
addEventHandler("LoginMarker30",getLocalPlayer(),function()

 
	tomarkerhastsh30 = true 
end)

addEvent("LeaveMarker30",true)
addEventHandler("LeaveMarker30",getLocalPlayer(),function()

	 
	tomarkerhastsh30 = false 

end)
-------------
addEvent("LoginMarker31",true)
addEventHandler("LoginMarker31",getLocalPlayer(),function()

 
	tomarkerhastsh31 = true 
end)

addEvent("LeaveMarker31",true)
addEventHandler("LeaveMarker31",getLocalPlayer(),function()

	 
	tomarkerhastsh31 = false 

end)

addEvent("LoginMarker32",true)
addEventHandler("LoginMarker32",getLocalPlayer(),function()

 
	tomarkerhastsh32 = true 
end)

addEvent("LeaveMarker32",true)
addEventHandler("LeaveMarker32",getLocalPlayer(),function()

	 
	tomarkerhastsh32 = false 

end)
--------
addEvent("LoginMarker33",true)
addEventHandler("LoginMarker33",getLocalPlayer(),function()

 
	tomarkerhastsh33 = true 
end)

addEvent("LeaveMarker33",true)
addEventHandler("LeaveMarker33",getLocalPlayer(),function()

	 
	tomarkerhastsh33 = false 

end)

addEvent("LoginMarker34",true)
addEventHandler("LoginMarker34",getLocalPlayer(),function()

 
	tomarkerhastsh34 = true 
end)

addEvent("LeaveMarker34",true)
addEventHandler("LeaveMarker34",getLocalPlayer(),function()

	 
	tomarkerhastsh34 = false 

end)
-----------
addEvent("LoginMarker35",true)
addEventHandler("LoginMarker35",getLocalPlayer(),function()

 
	tomarkerhastsh35 = true 
end)

addEvent("LeaveMarker35",true)
addEventHandler("LeaveMarker35",getLocalPlayer(),function()

	 
	tomarkerhastsh35 = false 

end)

addEvent("LoginMarker36",true)
addEventHandler("LoginMarker36",getLocalPlayer(),function()

 
	tomarkerhastsh36 = true 
end)

addEvent("LeaveMarker36",true)
addEventHandler("LeaveMarker36",getLocalPlayer(),function()

	 
	tomarkerhastsh36 = false 

end)
-----------
addEvent("LoginMarker37",true)
addEventHandler("LoginMarker37",getLocalPlayer(),function()

 
	tomarkerhastsh37 = true 
end)

addEvent("LeaveMarker37",true)
addEventHandler("LeaveMarker37",getLocalPlayer(),function()

	 
	tomarkerhastsh37 = false 

end)

addEvent("LoginMarker38",true)
addEventHandler("LoginMarker38",getLocalPlayer(),function()

 
	tomarkerhastsh38 = true 
end)

addEvent("LeaveMarker38",true)
addEventHandler("LeaveMarker38",getLocalPlayer(),function()

	 
	tomarkerhastsh38 = false 

end)
--------
addEvent("LoginMarker39",true)
addEventHandler("LoginMarker39",getLocalPlayer(),function()

 
	tomarkerhastsh39 = true 
end)

addEvent("LeaveMarker39",true)
addEventHandler("LeaveMarker39",getLocalPlayer(),function()

	 
	tomarkerhastsh39 = false 

end)

addEvent("LoginMarker40",true)
addEventHandler("LoginMarker40",getLocalPlayer(),function()

 
	tomarkerhastsh40 = true 
end)

addEvent("LeaveMarker40",true)
addEventHandler("LeaveMarker40",getLocalPlayer(),function()

	 
	tomarkerhastsh40 = false 

end)
---------
addEvent("LoginMarker41",true)
addEventHandler("LoginMarker41",getLocalPlayer(),function()

 
	tomarkerhastsh41 = true 
end)

addEvent("LeaveMarker41",true)
addEventHandler("LeaveMarker41",getLocalPlayer(),function()

	 
	tomarkerhastsh41 = false 

end)

addEvent("LoginMarker42",true)
addEventHandler("LoginMarker42",getLocalPlayer(),function()

 
	tomarkerhastsh42 = true 
end)

addEvent("LeaveMarker42",true)
addEventHandler("LeaveMarker42",getLocalPlayer(),function()

	 
	tomarkerhastsh42 = false 

end)
--------
addEvent("LoginMarker43",true)
addEventHandler("LoginMarker43",getLocalPlayer(),function()

 
	tomarkerhastsh43 = true 
end)

addEvent("LeaveMarker43",true)
addEventHandler("LeaveMarker43",getLocalPlayer(),function()

	 
	tomarkerhastsh43 = false 

end)

addEvent("LoginMarker44",true)
addEventHandler("LoginMarker44",getLocalPlayer(),function()

 
	tomarkerhastsh44 = true 
end)

addEvent("LeaveMarker44",true)
addEventHandler("LeaveMarker44",getLocalPlayer(),function()

	 
	tomarkerhastsh44 = false 

end)
--------------
addEvent("LoginMarker45",true)
addEventHandler("LoginMarker45",getLocalPlayer(),function()

 
	tomarkerhastsh45 = true 
end)

addEvent("LeaveMarker45",true)
addEventHandler("LeaveMarker45",getLocalPlayer(),function()

	 
	tomarkerhastsh45 = false 

end)

addEvent("LoginMarker46",true)
addEventHandler("LoginMarker46",getLocalPlayer(),function()

 
	tomarkerhastsh46 = true 
end)

addEvent("LeaveMarker46",true)
addEventHandler("LeaveMarker46",getLocalPlayer(),function()

	 
	tomarkerhastsh46 = false 

end)
--------------
addEvent("LoginMarker47",true)
addEventHandler("LoginMarker47",getLocalPlayer(),function()

 
	tomarkerhastsh47 = true 
end)

addEvent("LeaveMarker47",true)
addEventHandler("LeaveMarker47",getLocalPlayer(),function()

	 
	tomarkerhastsh47 = false 

end)

addEvent("LoginMarker48",true)
addEventHandler("LoginMarker48",getLocalPlayer(),function()

 
	tomarkerhastsh48 = true 
end)

addEvent("LeaveMarker48",true)
addEventHandler("LeaveMarker48",getLocalPlayer(),function()

	 
	tomarkerhastsh48 = false 

end)
--------------
addEvent("LoginMarker49",true)
addEventHandler("LoginMarker49",getLocalPlayer(),function()

 
	tomarkerhastsh49 = true 
end)

addEvent("LeaveMarker49",true)
addEventHandler("LeaveMarker49",getLocalPlayer(),function()

	 
	tomarkerhastsh49 = false 

end)

addEvent("LoginMarker50",true)
addEventHandler("LoginMarker50",getLocalPlayer(),function()

 
	tomarkerhastsh50 = true 
end)

addEvent("LeaveMarker50",true)
addEventHandler("LeaveMarker450",getLocalPlayer(),function()

	 
	tomarkerhastsh50 = false 

end)
----------------
addEvent("LoginMarker51",true)
addEventHandler("LoginMarker51",getLocalPlayer(),function()

 
	tomarkerhastsh51 = true 
end)

addEvent("LeaveMarker51",true)
addEventHandler("LeaveMarker51",getLocalPlayer(),function()

	 
	tomarkerhastsh51 = false 

end)

-----------------------End End-----------------------------------





--=============================================Create==================================
local Create = false
addEvent("CreateTrue1",true)
addEventHandler("CreateTrue1",getLocalPlayer(),function()

	 
	Create = true 

end)
addEvent("CreateFalse1",true)
addEventHandler("CreateFalse1",getLocalPlayer(),function()

	 
	Create = false 

end)








Box1 = false
Box2 = false
Box3 = false
Box4 = false
Box5 = false
Box6 = false
Box7 = false
Box8 = false
Box9 = false
Box10 = false
Box11 = false
Box12 = false
Box13 = false
Box14 = false
Box15 = false
Box16 = false
Box17 = false
Box18 = false
Box19 = false
Box20 = false
Box21 = false
Box22 = false
Box23 = false
Box24 = false
Box25 = false
Box26 = false
Box27 = false
Box28 = false
Box29 = false
Box30 = false
Box31 = false
Box32 = false
Box33 = false
Box34 = false
Box35 = false
Box36 = false
Box37 = false
Box38 = false
Box39 = false
Box40 = false
Box41 = false
Box42 = false
Box43 = false
Box44 = false
Box45 = false
Box46 = false
Box47 = false
Box48 = false
Box49 = false
Box50 = false
Box51 = false


function Sik(button ,press)
	if (press) then
		if button == "e" then
			if GhavasBodan == true then
				if tomarkerhastsh1 == true and Box1 == false then
					triggerServerEvent("Give1", getLocalPlayer(), getLocalPlayer() )
					bind = true	
					Box1 = true 
					setTimer(function()
				
						Box1 = false
					end,42000,1)
					
				elseif tomarkerhastsh2 == true and Box2 == false then 
					triggerServerEvent("Give2", getLocalPlayer(), getLocalPlayer() )
					Box2 = true 
					setTimer(function()
				
						Box2 = false
					end,42000,1)

				elseif tomarkerhastsh3 == true and Box3 == false then 
					triggerServerEvent("Give3", getLocalPlayer(), getLocalPlayer() )
					Box3 = true 
					setTimer(function()
				
						Box3 = false
					end,42000,1)

				elseif tomarkerhastsh4 == true and Box4 == false then 
					triggerServerEvent("Give4", getLocalPlayer(), getLocalPlayer() )
					Box4 = true 
					setTimer(function()
				
						Box4 = false
					end,42000,1)

				elseif tomarkerhastsh5 == true and Box5 == false then 
					triggerServerEvent("Give5", getLocalPlayer(), getLocalPlayer() )
					Box5 = true 
					setTimer(function()
				
						Box5 = false
					end,42000,1)

				elseif tomarkerhastsh6 == true and Box6 == false then 
					triggerServerEvent("Give6", getLocalPlayer(), getLocalPlayer() )
					Box6 = true 
					setTimer(function()
				
						Box6 = false
					end,42000,1)

				elseif tomarkerhastsh7 == true and Box7 == false then 
					triggerServerEvent("Give7", getLocalPlayer(), getLocalPlayer() )
					Box7 = true 
					setTimer(function()
				
						Box7 = false
					end,42000,1)

				elseif tomarkerhastsh8 == true and Box8 == false then 
					triggerServerEvent("Give8", getLocalPlayer(), getLocalPlayer() )
					Box8 = true 
					setTimer(function()
				
						Box8 = false
					end,42000,1)

				elseif tomarkerhastsh9 == true and Box9 == false then 
					triggerServerEvent("Give9", getLocalPlayer(), getLocalPlayer() )
					Box9 = true 
					setTimer(function()
				
						Box9 = false
					end,42000,1)

				elseif tomarkerhastsh10 == true and Box10 == false then 
					triggerServerEvent("Give10", getLocalPlayer(), getLocalPlayer() )
					Box10 = true 
					setTimer(function()
				
						Box10 = false
					end,42000,1)

				elseif tomarkerhastsh11 == true and Box11 == false then 
					triggerServerEvent("Give11", getLocalPlayer(), getLocalPlayer() )
					Box11 = true 
					setTimer(function()
				
						Box11 = false
					end,42000,1)

				elseif tomarkerhastsh12 == true and Box12 == false then 
					triggerServerEvent("Give12", getLocalPlayer(), getLocalPlayer() )
					Box12 = true 
					setTimer(function()
				
						Box12 = false
					end,42000,1)

				elseif tomarkerhastsh13 == true and Box13 == false then 
					triggerServerEvent("Give13", getLocalPlayer(), getLocalPlayer() )
					Box13 = true 
					setTimer(function()
				
						Box13 = false
					end,42000,1)

				elseif tomarkerhastsh14 == true and Box14 == false then 
					triggerServerEvent("Give14", getLocalPlayer(), getLocalPlayer() )
					Box14 = true 
					setTimer(function()
				
						Box14 = false
					end,42000,1)

				elseif tomarkerhastsh15 == true and Box15 == false then 
					triggerServerEvent("Give15", getLocalPlayer(), getLocalPlayer() )
					Box15 = true 
					setTimer(function()
				
						Box15 = false
					end,42000,1)

				elseif tomarkerhastsh16 == true and Box16 == false then 
					triggerServerEvent("Give16", getLocalPlayer(), getLocalPlayer() )
					Box16 = true 
					setTimer(function()
				
						Box16 = false
					end,42000,1)

				elseif tomarkerhastsh17 == true and Box17 == false then 
					triggerServerEvent("Give17", getLocalPlayer(), getLocalPlayer() )
					Box17 = true 
					setTimer(function()
				
						Box17 = false
					end,42000,1)

				elseif tomarkerhastsh18 == true and Box18 == false then 
					triggerServerEvent("Give18", getLocalPlayer(), getLocalPlayer() )
					Box18 = true 
					setTimer(function()
				
						Box18 = false
					end,42000,1)

				elseif tomarkerhastsh19 == true and Box19 == false then 
					triggerServerEvent("Give19", getLocalPlayer(), getLocalPlayer() )
					Box19 = true 
					setTimer(function()
				
						Box19 = false
					end,42000,1)

				elseif tomarkerhastsh20 == true and Box20 == false then 
					triggerServerEvent("Give20", getLocalPlayer(), getLocalPlayer() )
					Box20 = true 
					setTimer(function()
				
						Box20 = false
					end,42000,1)

				elseif tomarkerhastsh21 == true and Box21 == false then 
					triggerServerEvent("Give21", getLocalPlayer(), getLocalPlayer() )
					Box21 = true 
					setTimer(function()
				
						Box21 = false
					end,42000,1)

				elseif tomarkerhastsh22 == true and Box22 == false then 
					triggerServerEvent("Give2", getLocalPlayer(), getLocalPlayer() )
					Box22 = true 
					setTimer(function()
				
						Box22 = false
					end,42000,1)

				elseif tomarkerhastsh23 == true and Box23 == false then 
					triggerServerEvent("Give23", getLocalPlayer(), getLocalPlayer() )
					Box23 = true 
					setTimer(function()
				
						Box23 = false
					end,42000,1)

				elseif tomarkerhastsh24 == true and Box24 == false then 
					triggerServerEvent("Give24", getLocalPlayer(), getLocalPlayer() )
					Box24 = true 
					setTimer(function()
				
						Box24 = false
					end,42000,1)

				elseif tomarkerhastsh25 == true and Box25 == false then 
					triggerServerEvent("Give25", getLocalPlayer(), getLocalPlayer() )
					Box25 = true 
					setTimer(function()
				
						Box25 = false
					end,42000,1)

				elseif tomarkerhastsh26 == true and Box26 == false then 
					triggerServerEvent("Give26", getLocalPlayer(), getLocalPlayer() )
					Box26 = true 
					setTimer(function()
				
						Box26 = false
					end,42000,1)

				elseif tomarkerhastsh27 == true and Box27 == false then 
					triggerServerEvent("Give27", getLocalPlayer(), getLocalPlayer() )
					Box27 = true 
					setTimer(function()
				
						Box27 = false
					end,42000,1)

				elseif tomarkerhastsh28 == true and Box28 == false then 
					triggerServerEvent("Give28", getLocalPlayer(), getLocalPlayer() )
					Box28 = true 
					setTimer(function()
				
						Box28 = false
					end,42000,1)

				elseif tomarkerhastsh29 == true and Box2 == false then 
					triggerServerEvent("Give29", getLocalPlayer(), getLocalPlayer() )
					Box29 = true 
					setTimer(function()
				
						Box29 = false
					end,42000,1)

				elseif tomarkerhastsh30 == true and Box30 == false then 
					triggerServerEvent("Give30", getLocalPlayer(), getLocalPlayer() )
					Box30 = true 
					setTimer(function()
				
						Box30 = false
					end,42000,1)

				elseif tomarkerhastsh31 == true and Box31 == false then 
					triggerServerEvent("Give2", getLocalPlayer(), getLocalPlayer() )
					Box31 = true 
					setTimer(function()
				
						Box31 = false
					end,42000,1)

				elseif tomarkerhastsh32 == true and Box32 == false then 
					triggerServerEvent("Give32", getLocalPlayer(), getLocalPlayer() )
					Box32 = true 
					setTimer(function()
				
						Box32 = false
					end,42000,1)

				elseif tomarkerhastsh33 == true and Box33 == false then 
					triggerServerEvent("Give33", getLocalPlayer(), getLocalPlayer() )
					Box33 = true 
					setTimer(function()
				
						Box33 = false
					end,42000,1)

				elseif tomarkerhastsh34 == true and Box34 == false then 
					triggerServerEvent("Give34", getLocalPlayer(), getLocalPlayer() )
					Box34 = true 
					setTimer(function()
				
						Box34 = false
					end,42000,1)

				elseif tomarkerhastsh35 == true and Box35 == false then 
					triggerServerEvent("Give35", getLocalPlayer(), getLocalPlayer() )
					Box35 = true 
					setTimer(function()
				
						Box35 = false
					end,42000,1)

				elseif tomarkerhastsh36 == true and Box36 == false then 
					triggerServerEvent("Give36", getLocalPlayer(), getLocalPlayer() )
					Box36 = true 
					setTimer(function()
				
						Box36 = false
					end,42000,1)

				elseif tomarkerhastsh37 == true and Box37 == false then 
					triggerServerEvent("Give37", getLocalPlayer(), getLocalPlayer() )
					Box37 = true 
					setTimer(function()
				
						Box37 = false
					end,42000,1)

				elseif tomarkerhastsh38 == true and Box38 == false then 
					triggerServerEvent("Give38", getLocalPlayer(), getLocalPlayer() )
					Box38 = true 
					setTimer(function()
				
						Box38 = false
					end,42000,1)

				elseif tomarkerhastsh39 == true and Box39 == false then 
					triggerServerEvent("Give39", getLocalPlayer(), getLocalPlayer() )
					Box39 = true 
					setTimer(function()
				
						Box39 = false
					end,42000,1)

				elseif tomarkerhastsh40 == true and Box40 == false then 
					triggerServerEvent("Give40", getLocalPlayer(), getLocalPlayer() )
					Box40 = true 
					setTimer(function()
				
						Box40 = false
					end,42000,1)

				elseif tomarkerhastsh41 == true and Box41 == false then 
					triggerServerEvent("Give41", getLocalPlayer(), getLocalPlayer() )
					Box41 = true 
					setTimer(function()
				
						Box41 = false
					end,42000,1)

				elseif tomarkerhastsh42 == true and Box42 == false then 
					triggerServerEvent("Give42", getLocalPlayer(), getLocalPlayer() )
					Box42 = true 
					setTimer(function()
				
						Box42 = false
					end,42000,1)

				elseif tomarkerhastsh43 == true and Box43 == false then 
					triggerServerEvent("Give43", getLocalPlayer(), getLocalPlayer() )
					Box43 = true 
					setTimer(function()
				
						Box43 = false
					end,42000,1)

				elseif tomarkerhastsh44 == true and Box44 == false then 
					triggerServerEvent("Give44", getLocalPlayer(), getLocalPlayer() )
					Box44 = true 
					setTimer(function()
				
						Box44 = false
					end,42000,1)

				elseif tomarkerhastsh45 == true and Box45 == false then 
					triggerServerEvent("Give45", getLocalPlayer(), getLocalPlayer() )
					Box45 = true 
					setTimer(function()
				
						Box45 = false
					end,42000,1)

				elseif tomarkerhastsh46 == true and Box46 == false then 
					triggerServerEvent("Give46", getLocalPlayer(), getLocalPlayer() )
					Box46 = true 
					setTimer(function()
				
						Box46 = false
					end,42000,1)

				elseif tomarkerhastsh47 == true and Box47 == false then 
					triggerServerEvent("Give47", getLocalPlayer(), getLocalPlayer() )
					Box47 = true 
					setTimer(function()
				
						Box47 = false
					end,42000,1)
					
				elseif tomarkerhastsh48 == true and Box48 == false then 
					triggerServerEvent("Give48", getLocalPlayer(), getLocalPlayer() )
					Box48 = true 
					setTimer(function()
				
						Box448 = false
					end,42000,1)

				elseif tomarkerhastsh49 == true and Box49 == false then 
					triggerServerEvent("Give49", getLocalPlayer(), getLocalPlayer() )
					Box49 = true 
					setTimer(function()
				
						Box49 = false
					end,42000,1)

				elseif tomarkerhastsh50 == true and Box50 == false then 
					triggerServerEvent("Give50", getLocalPlayer(), getLocalPlayer() )
					Box50 = true 
					setTimer(function()
				
						Box450 = false
					end,42000,1)

				elseif tomarkerhastsh51 == true and Box51 == false then 
					triggerServerEvent("Give51", getLocalPlayer(), getLocalPlayer() )
					Box51 = true 
					setTimer(function()
				
						Box51 = false
					end,42000,1)

				end
			end
				
		end
	end
end




addEventHandler("onClientKey",root,Sik)



addEventHandler ( "onClientPlayerWasted", getLocalPlayer(),
function()

	if GhavasBodan == true then
		triggerServerEvent("GhavasNSho", getLocalPlayer(), getLocalPlayer() )
		triggerServerEvent("cancelStat", getLocalPlayer(), getLocalPlayer() )
		outputChatBox("Shoma Az Job Kharej Shodid!")
		GhavasBodan = false
	end

end)




----------------------------------------------------- Rob Mini Bank -----------------------------------------------------

--[[local screenW, screenH = guiGetScreenSize()

local BG = {}
local Timer = {}
local TimerTime = {}
local Prog = {}

addEvent("RobMiniBankStarted",true)
addEventHandler("RobMiniBankStarted",getLocalPlayer(),function(p,pl)
	BG[pl] = guiCreateStaticImage((screenW-400)/2,(screenH-1000)/2,400,55, "Files/Box.png", false)
	Timer[pl] = guiCreateLabel(0.0,0.15,1,0.6,"300s Ta Etmam Rob",true,BG[pl])
	guiLabelSetColor(Timer[pl],255,0,0,0)
	guiLabelSetHorizontalAlign(Timer[pl],"center")
	guiSetFont(Timer[pl],guiCreateFont("Files/Font.ttf", 25))
	setElementData(pl,"inRobMiniBank",true)
	Prog[pl] = 0 
	pls = pl
	setTimer(function()
		if getElementData(pls,"inRobMiniBank") == true then
			color = math.sin(getTickCount()/1750)*255
			guiLabelSetColor(Timer[pl],255,color,color)
			Prog[pls] = math.min(Prog[pls]+0.005,0.6) 
			_,Position,_ = interpolateBetween(0,0,0,0,-200,0,Prog[pls],"OutInBack") 
			guiSetPosition(BG[pls],(screenW-400)/2,(screenH-1000)/2-Position)
		end
	end,0,0)
	TimeKamKon()
	Alarm1()
end)

function Alarm1()
    AlarmS = playSound3D("Files/Alarm.mp3",1401.9,-1628.8,12.7)
    setSoundVolume(AlarmS, 0.1)
    setSoundMinDistance(AlarmS, 0)
    setSoundMaxDistance(AlarmS, 100)
end

function TimeKamKon()
	if getElementData(localPlayer,"inRobMiniBank") == true then
		if TimerTime[localPlayer] == nil then
			TimerTime[localPlayer] = 300
		elseif TimerTime[localPlayer] == 0 then
			guiSetText(Timer[localPlayer],"0s Ta Etmam Rob")
			if getElementData(localPlayer,"inRobMiniBank") == true then
				if BG[localPlayer] then
					triggerServerEvent("RobMiniBankFinished",localPlayer,localPlayer)
					setElementData(localPlayer,"inRobMiniBank",false)
					Prog[localPlayer] = 0
					TimerTime[localPlayer] = 301
					destroyElement(BG[localPlayer])
				end
			end
		else
			TimerTime[localPlayer] = TimerTime[localPlayer]-1
			guiSetText(Timer[localPlayer],""..TimerTime[localPlayer].."s Ta Etmam Rob")
		end
		setTimer(TimeKamKon,math.random(1000,1000),1)
	end
end]]

----------------------------------------------------- Rob Mini Bank -----------------------------------------------------