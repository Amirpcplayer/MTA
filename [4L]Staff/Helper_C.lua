engineImportTXD(engineLoadTXD("Skins/152.txd"),152)
engineReplaceModel(engineLoadDFF("Skins/152.dff",0),152)
engineImportTXD(engineLoadTXD("Skins/177.txd"),177)
engineReplaceModel(engineLoadDFF("Skins/177.dff",0),177)
local screenW,screenH = guiGetScreenSize()
notf = exports["[4L]Notification"]

if screenW <= 1024 and screenH <= 768 then
	FontRage = guiCreateFont("Files/Fonts/Font.ttf", 7)
else
	FontRage = guiCreateFont("Files/Fonts/Font.ttf", 10)
end


guiSetInputMode("no_binds_when_editing")

HelpmeBG = guiCreateWindow(0.40, 0.27, 0.21, 0.40, "Helpme", true)
HelpmeLabel = guiCreateLabel(0.06, 0.1, 0.88, 0.2, "Helpme : !", true, HelpmeBG)
HelpmeMemo = guiCreateMemo(0.12, 0.27, 0.76, 0.46, "", true, HelpmeBG)
HelpmeSubmit = guiCreateButton(0.12, 0.76, 0.30, 0.10, "Send", true, HelpmeBG)
HelpmeClose = guiCreateButton(0.58, 0.76, 0.30, 0.10, "Close", true, HelpmeBG)

guiWindowSetMovable(HelpmeBG, false)
guiWindowSetSizable(HelpmeBG, false)
guiSetAlpha(HelpmeBG, 1.00)
guiSetFont(HelpmeLabel, FontRage)
guiLabelSetHorizontalAlign(HelpmeLabel, "center", false)
guiLabelSetVerticalAlign(HelpmeLabel, "center")
guiSetFont(HelpmeSubmit, "default-bold-small")
guiSetProperty(HelpmeSubmit, "NormalTextColour", "FF00D318")
guiSetFont(HelpmeClose, "default-bold-small")
guiSetProperty(HelpmeClose, "NormalTextColour", "FFFE1319")


-- Helper Panel
HelperBG = guiCreateWindow(0.23, 0.20, 0.54, 0.59, "Helper Panel", true)
guiWindowSetMovable(HelperBG, false)
guiWindowSetSizable(HelperBG, false)
guiSetAlpha(HelperBG, 1.00)
TabPage = guiCreateTabPanel(0.01, 0.05, 0.97, 0.93, true, HelperBG)
MainTag = guiCreateTab("Main", TabPage)
ToggleDuty = guiCreateButton(0.38, 0.05, 0.12, 0.08, "Toggle Duty", true, MainTag)
guiSetFont(ToggleDuty, "default-bold-small")
guiSetProperty(ToggleDuty, "NormalTextColour", "FFFDFEFE")
HelperList = guiCreateGridList(0.01, 0.03, 0.35, 0.95, true, MainTag)
guiGridListAddColumn(HelperList, "ID", 0.13)
guiGridListAddColumn(HelperList, "Name", 0.4)
guiGridListAddColumn(HelperList, "Rank", 0.3)
HelpsTab = guiCreateTab("Helps", TabPage)
HelpList = guiCreateGridList(0.01, 0.03, 0.35, 0.94, true, HelpsTab)
guiGridListAddColumn(HelpList, "Help-ID", 0.2)
guiGridListAddColumn(HelpList, "Player", 0.6)
AcceptHelp = guiCreateButton(0.37, 0.11, 0.15, 0.07, "Accept", true, HelpsTab)
guiSetFont(AcceptHelp, "default-bold-small")
guiSetProperty(AcceptHelp, "NormalTextColour", "FFFEFEFE")
ReadHelp = guiCreateButton(0.37, 0.20, 0.15, 0.07, "Read", true, HelpsTab)
guiSetFont(ReadHelp, "default-bold-small")
guiSetProperty(ReadHelp, "NormalTextColour", "FFFEFEFE")
HelpMemo = guiCreateMemo(0.37, 0.30, 0.33, 0.56, "", true, HelpsTab)
LogsTab = guiCreateTab("Logs", TabPage)
HelpLogs = guiCreateMemo(0.02, 0.04, 0.96, 0.92, "", true, LogsTab)
guiMemoSetReadOnly(HelpLogs, true)
guiMemoSetReadOnly(HelpMemo, true)

guiSetProperty(HelpmeBG,"Visible","False")
guiSetProperty(HelperBG,"Visible","False")

-- Tables
loadedTexts = {}

bindKey("F7","down",function()
	if ( guiGetProperty(HelperBG,"Visible") == "False" ) then
		triggerServerEvent("helper:RequestShowHelperPanel",getLocalPlayer(),getLocalPlayer())
	else
		guiSetProperty(HelperBG,"Visible","False")
		showCursor(false)
	end
end)

LogText = ""

Characters = {
{"a"},{"b"},{"c"},{"d"},{"e"},{"f"},{"g"},{"h"},{"i"},{"j"},{"k"},{"l"},
{"m"},{"n"},{"o"},{"p"},{"q"},{"r"},{"s"},{"t"},{"u"},{"v"},{"w"},{"x"},
{"y"},{"z"},{"1"},{"2"},{"3"},{"4"},{"5"},{"6"},{"7"},{"8"},{"9"},{"0"},
}

function IsRealText(Text)
	TheResult = false
	for I,V in ipairs(Characters) do
		if string.find(string.lower(Text),string.lower(V[1])) then
			TheResult = true
		end
	end
	return TheResult
end


addEvent("helper:showHelpmePanel",true)
addEvent("helper:hideHelpmePanel",true)
addEvent("helper:playSubmit",true)
addEvent("helper:ShowHelperPanel",true)
addEvent("helper:AddHelpOnHelpsGridList",true)
addEvent("helper:AddHelperOnList",true)
addEvent("helper:clearHelps",true)
addEvent("helper:sendLog",true)


addEventHandler("helper:showHelpmePanel",getLocalPlayer(),function(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		if guiGetProperty(HelpmeBG,"Visible") == "False" then
			guiSetProperty(HelpmeBG,"Visible","True")
			guiSetText(HelpmeMemo,"")
			showCursor(true)
		end
	end
end)

addEventHandler("helper:hideHelpmePanel",getLocalPlayer(),function(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		if guiGetProperty(HelpmeBG,"Visible") == "True" then
			guiSetProperty(HelpmeBG,"Visible","False")
			guiSetText(HelpmeMemo,"")
			showCursor(false)
		end
	end
end)

addEventHandler("helper:playSubmit",getLocalPlayer(),function(thePlayer)
	if ( thePlayer == getLocalPlayer() ) then
		local TheSound = playSound("Files/Sounds/Submit.mp3",false)
		setSoundVolume(TheSound,1.00)
	end
end)

function PlayClick()
	local TheSound = playSound("Files/Sounds/Click.mp3",false)
	setSoundVolume(TheSound,1.00)
end

addEventHandler("helper:ShowHelperPanel",getLocalPlayer(),function()
	guiSetProperty(HelperBG,"Visible","True")
	showCursor(true)
	guiGridListClear(HelpList)
	guiGridListClear(HelperList)
	loadedTexts = {}
end)


addEventHandler("helper:clearHelps",getRootElement(),function()
	guiGridListClear(HelpList)
	loadedTexts = {}
end)


addEventHandler("helper:AddHelpOnHelpsGridList",getRootElement(),function(thePlayer,HelpID,HelpBy,HelpmeText)
	local theID = guiGridListAddRow(HelpList)
	guiGridListSetItemText(HelpList, theID, 1, HelpID, false, false)
	guiGridListSetItemText(HelpList, theID, 2, HelpBy, false, false)
	loadedTexts[HelpID] = HelpmeText
end)


addEventHandler("helper:AddHelperOnList",getLocalPlayer(),function(thePlayer,pID,pName,pHelper)
	local theID = guiGridListAddRow(HelperList)
	guiGridListSetItemText(HelperList, theID, 1, pID, false, false)
	guiGridListSetItemText(HelperList, theID, 2, pName, false, false)
	guiGridListSetItemText(HelperList, theID, 3, pHelper, false, false)
end)

addEventHandler("helper:sendLog",getRootElement(),function(thePlayer,FinalText)
	LogText = ""..LogText.."\n"..FinalText..""
	guiSetText(HelpLogs,LogText)
end)

addEventHandler("onClientGUIClick",getRootElement(),function()
	if ( source == HelpmeClose ) then
		if guiGetProperty(HelpmeBG,"Visible") == "True" then
			guiSetProperty(HelpmeBG,"Visible","False")
			guiSetText(HelpmeMemo,"")
			showCursor(false)
			PlayClick()
		end
	elseif ( source == HelpmeSubmit ) then
		PlayClick()
		local HelpText = guiGetText(HelpmeMemo)
		if ( HelpText ) then
			if ( IsRealText(HelpText) ) then
				triggerServerEvent("helper:SubmitHelpme",getLocalPlayer(),getLocalPlayer(),HelpText)
			else
				notf:addNotification("Lotfan Yek Matne Sahih Benevisid!","error")
			end
		else
			notf:addNotification("Lotfan Yek Matne Sahih Benevisid!","error")
		end
	elseif ( source == ToggleDuty ) then
		triggerServerEvent("helper:toggleDuty",getLocalPlayer(),getLocalPlayer())
	elseif ( source == ReadHelp ) then
		if guiGridListGetSelectedItem(HelpList) >= 0 then
			guiSetText(HelpMemo,loadedTexts[tonumber(guiGridListGetItemText ( HelpList, guiGridListGetSelectedItem ( HelpList ), 1 ))])
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Darkhaste Help ro Entekhab Konid!","error")
		end
	elseif ( source == AcceptHelp ) then
		if guiGridListGetSelectedItem(HelpList) >= 0 then
			triggerServerEvent("helper:acceptHelp",getLocalPlayer(),getLocalPlayer(),tonumber(guiGridListGetItemText ( HelpList, guiGridListGetSelectedItem ( HelpList ), 1 )))
		else
			exports["[4L]Notification"]:addNotification("Lotfan Yek Darkhaste Help ro Entekhab Konid!","error")
		end
	end
end)