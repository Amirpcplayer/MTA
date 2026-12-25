notfSys = exports["[4L]Notification"]

RegisterBG = guiCreateStaticImage(0.32, 0.14, 0.35, 0.73, "assets/Register.png", true)

MaleButton = guiCreateStaticImage(0.25, 0.60, 0.21, 0.18, "assets/Male.png", true, RegisterBG)
FemaleButton = guiCreateStaticImage(0.53, 0.60, 0.21, 0.18, "assets/Female.png", true, RegisterBG)
SubmitButton = guiCreateStaticImage(0.30, 0.85, 0.40, 0.11, "assets/Submit.png", true, RegisterBG)
RealNameLabel = guiCreateLabel(0.37, 0.1899, 0.57, 0.04, "", true, RegisterBG)
local font0_rage = guiCreateFont("assets/rage.ttf", 15)
guiSetFont(RealNameLabel, font0_rage)
guiLabelSetColor(RealNameLabel, 255, 255, 255)
ReferralLabel = guiCreateLabel(0.318, 0.315, 0.62, 0.04, "", true, RegisterBG)
guiSetFont(ReferralLabel, font0_rage)
guiLabelSetColor(ReferralLabel, 255, 255, 255)
AgeLabel = guiCreateLabel(0.20, 0.443, 0.73, 0.04, "", true, RegisterBG)
guiSetFont(AgeLabel, font0_rage)
guiLabelSetColor(AgeLabel, 255, 255, 255)

guiSetVisible(RegisterBG,false)

addEvent("showInformationPage",true)
addEventHandler("showInformationPage",getLocalPlayer(),function(thePlayer)
	guiSetVisible(RegisterBG, true)
	showCursor(true)
end)



addEvent("closeInformationPage",true)
addEventHandler("closeInformationPage",getLocalPlayer(),function(thePlayer)
	guiSetVisible(RegisterBG, false)
	showCursor(false)
end)

function PlayClick()
	local Sound = playSound("assets/Click.mp3",false)
	setSoundVolume(Sound,1.00)
end

nowSex = 0

addEventHandler("onClientGUIClick",getRootElement(),function()
	nowLabel = 0
	if source == MaleButton then
		if nowSex == 1 then
			guiStaticImageLoadImage(MaleButton,"assets/Male.png")
			guiStaticImageLoadImage(FemaleButton,"assets/Female.png")
			nowSex = 0
		else
			guiStaticImageLoadImage(MaleButton,"assets/MaleA.png")
			guiStaticImageLoadImage(FemaleButton,"assets/Female.png")
			nowSex = 1
		end
		PlayClick()
	elseif source == FemaleButton then
		PlayClick()
		if nowSex == 2 then
			guiStaticImageLoadImage(MaleButton,"assets/Male.png")
			guiStaticImageLoadImage(FemaleButton,"assets/Female.png")
			nowSex = 0
		else
			guiStaticImageLoadImage(MaleButton,"assets/Male.png")
			guiStaticImageLoadImage(FemaleButton,"assets/FemaleA.png")
			nowSex = 2
		end
	elseif source == RealNameLabel then
		nowLabel = 1
	elseif source == ReferralLabel then
		nowLabel = 3
	elseif source == AgeLabel then
		nowLabel = 2
	elseif source == SubmitButton then
		if #guiGetText(RealNameLabel) >= 1 then
			if #guiGetText(AgeLabel) >= 1 then
				if nowSex >= 1 then
					triggerServerEvent("submitInformation",getLocalPlayer(),getLocalPlayer(),guiGetText(RealNameLabel),guiGetText(ReferralLabel),guiGetText(AgeLabel),nowSex) 
				else
					exports["[4L]Notification"]:addNotification("Jensiate Khod ra Entekhab Namaeid!","error")
				end
			else
				exports["[4L]Notification"]:addNotification("Sene Khod ra Vared Konid!","error")
			end
		else
			exports["[4L]Notification"]:addNotification("Esm Vaghei Khod ra Vared Konid!","error")
		end
	end
end)

nowLabel = 0

addEventHandler("onClientCharacter", getRootElement(),
function (character)
	local supportedCharacters = {
		["A"] = true, ["B"] = true, ["C"] = true, ["D"] = true, ["E"] = true, ["F"] = true, ["G"] = true, ["H"] = true, ["I"] = true, ["J"] = true,
		["K"] = true, ["L"] = true, ["M"] = true, ["N"] = true, ["O"] = true, ["P"] = true, ["Q"] = true, ["R"] = true, ["S"] = true, ["T"] = true,
		["U"] = true, ["V"] = true, ["W"] = true, ["X"] = true, ["Y"] = true, ["Z"] = true, 

		["a"] = true, ["b"] = true, ["c"] = true, ["d"] = true, 
		["e"] = true, ["f"] = true, ["g"] = true, ["h"] = true, ["i"] = true, ["j"] = true,
		["k"] = true, ["l"] = true, ["m"] = true, ["n"] = true, ["o"] = true, ["p"] = true, ["q"] = true, ["r"] = true, ["s"] = true, ["t"] = true,
		["u"] = true, ["v"] = true, ["w"] = true, ["x"] = true, ["y"] = true, ["z"] = true,
	}
	
	local supportedSymbols = {
		["["] = true, ["]"] = true, ["_"] = true, ["("] = true, 
		[")"] = true, ["."] = true, ["@"] = true, ["!"] = true, ["#"] = true,
	}

	local supportedNumbers = {
		["1"] = true, ["2"] = true, 
		["3"] = true, ["4"] = true, ["5"] = true, ["6"] = true, 
		["7"] = true, ["8"] = true, ["9"] = true, ["0"] = true,
	}
	if nowLabel == 1 then
		if supportedCharacters[character] then
			local LastText = guiGetText(RealNameLabel)
			guiSetText( RealNameLabel , ""..LastText..character.."" )
		end
	elseif nowLabel == 2 then
		if supportedNumbers[character] then
			local LastText = guiGetText(AgeLabel)
			guiSetText( AgeLabel , ""..LastText..character.."" )
		end
	elseif nowLabel == 3 then
		if supportedNumbers[character] then
			local LastText = guiGetText(ReferralLabel)
			guiSetText( ReferralLabel , ""..LastText..character.."" )
		end
	end
end)


function deleteLastCharacter(str)
	return(str:gsub("[%z\1-\127\194-\244][\128-\191]*$", ""))
end	

bindKey("backspace", "down", function ()
	if nowLabel then
		if nowLabel == 1 then
			if guiGetText(RealNameLabel) ~= "" then
				guiSetText( RealNameLabel , deleteLastCharacter ( guiGetText(RealNameLabel) ) )
			end
		elseif nowLabel == 2 then
			if guiGetText(AgeLabel) ~= "" then
				guiSetText( AgeLabel , deleteLastCharacter ( guiGetText(AgeLabel) ) )
			end
		elseif nowLabel == 3 then
			if guiGetText(ReferralLabel) ~= "" then
				guiSetText( ReferralLabel , deleteLastCharacter ( guiGetText(ReferralLabel) ) )
			end
		end
	end
end)