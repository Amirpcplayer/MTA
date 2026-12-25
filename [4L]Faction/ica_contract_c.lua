-- ICA contract panel: player selection + contract cash amount.
local sx, sy = guiGetScreenSize()
local w, h = 620, 470
local x, y = (sx-w)/2, (sy-h)/2
local contractWindow = guiCreateWindow(x,y,w,h,"CONTRACT | CIVILIAN",false)
guiWindowSetSizable(contractWindow,false)
guiSetVisible(contractWindow,false)

local searchEdit = guiCreateEdit(24,42,572,32,"Search player...",false,contractWindow)
local playerGrid = guiCreateGridList(24,84,572,270,false,contractWindow)
local nameColumn = guiGridListAddColumn(playerGrid,"Player",0.58)
local idColumn = guiGridListAddColumn(playerGrid,"ID",0.16)
local statusColumn = guiGridListAddColumn(playerGrid,"Contract",0.2)
local amountLabel = guiCreateLabel(24,366,170,24,"Contract cash amount:",false,contractWindow)
guiLabelSetVerticalAlign(amountLabel,"center")
local amountEdit = guiCreateEdit(194,362,180,32,"5000",false,contractWindow)
guiEditSetMaxLength(amountEdit,10)
local submitButton = guiCreateButton(390,360,206,36,"PLACE CONTRACT",false,contractWindow)
local closeButton = guiCreateButton(24,414,572,32,"CLOSE",false,contractWindow)

local cachedPlayers = {}
local selectedTargetID = nil

local function refreshList()
	guiGridListClear(playerGrid)
	local filter = string.lower(guiGetText(searchEdit) or "")
	for _, entry in ipairs(cachedPlayers) do
		local name = tostring(entry.name or "")
		if filter == "" or string.find(string.lower(name),filter,1,true) then
			local row = guiGridListAddRow(playerGrid)
			guiGridListSetItemText(playerGrid,row,name,false,false)
			guiGridListSetItemText(playerGrid,row,tostring(entry.id),false,false)
			guiGridListSetItemText(playerGrid,row,entry.hasContract and "Active" or "Available",false,false)
			guiGridListSetItemData(playerGrid,row,nameColumn,tonumber(entry.id))
		end
	end
end

addEvent("ICAContract:Open",true)
addEventHandler("ICAContract:Open",localPlayer,function()
	guiSetVisible(contractWindow,true)
	guiSetText(searchEdit,"")
	guiSetText(amountEdit,"5000")
	selectedTargetID = nil
	showCursor(true)
	triggerServerEvent("ICAContract:RequestPlayers",localPlayer)
end)

addEvent("ICAContract:Players",true)
addEventHandler("ICAContract:Players",localPlayer,function(entries)
	cachedPlayers = type(entries) == "table" and entries or {}
	refreshList()
end)

addEventHandler("onClientGUIChanged",searchEdit,function()
	refreshList()
end)

addEventHandler("onClientGUIClick",playerGrid,function()
	local row = guiGridListGetSelectedItem(playerGrid)
	if row and row >= 0 then
		selectedTargetID = tonumber(guiGridListGetItemData(playerGrid,row,nameColumn))
	end
end,false)

addEventHandler("onClientGUIClick",submitButton,function()
	local row = guiGridListGetSelectedItem(playerGrid)
	if not row or row < 0 then
		outputChatBox("#ff4444[ICA] Player ra entekhab konid.",255,255,255,true)
		return
	end
	selectedTargetID = tonumber(guiGridListGetItemData(playerGrid,row,nameColumn))
	local amount = tonumber(guiGetText(amountEdit))
	if not selectedTargetID or not amount or amount < 5000 or amount ~= math.floor(amount) then
		outputChatBox("#ff4444[ICA] Mablagh bayad yek adad sahih va minimum 5000 bashad.",255,255,255,true)
		return
	end
	triggerServerEvent("ICAContract:Submit",localPlayer,selectedTargetID,amount)
	guiSetVisible(contractWindow,false)
	showCursor(false)
end,false)

addEventHandler("onClientGUIClick",closeButton,function()
	guiSetVisible(contractWindow,false)
	showCursor(false)
end,false)

addEventHandler("onClientKey",root,function(key,press)
	if key == "escape" and press and guiGetVisible(contractWindow) then
		cancelEvent()
		guiSetVisible(contractWindow,false)
		showCursor(false)
	end
end)
