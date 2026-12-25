GuiEditor = {
    isShow = false,
    BG = nil,
    Fonts = {},
    TunesElement = {
        Lable = {}, 
        Img = {}, 
        Scroll = {}, 
        ComboBox = {
            LeftPanel = {},
            RightPanel = {},
        },
        VehicleHnadelingesLable = {},
        Edit = {
            LeftPanel = {}, 
            RightPanel = {},
        },
    },
}
EngineSelected = 0
isVehicleHandelingesMoshtari = {}
isTunesOnPanelRuned = {
    LeftPanel = {},
    RightPanel = {},
    isTune = false,
}
Moshtari = nil 
CarID = nil 
function FindIDByIndex(index,id)
    IdOfIndex = 0 
    for i=1,#RightSide.ComboBox do 
        if RightSide.ComboBox[i][id] == index then 
            IdOfIndex = i 
        end
    end
    return tonumber(IdOfIndex)
end
function FindIDByIndexEditBox(index,id)
    IdOfIndexBx = 0 
    for i=1,#RightSide.EditBox do 
        if RightSide.EditBox[i][id] == index then 
            IdOfIndexBx = i 
        end
    end
    return tonumber(IdOfIndexBx)
end
screenW,screenH = guiGetScreenSize()
GuiEditor.Fonts["TitleFont"] = guiCreateFont("Data/Bold.ttf",screenW/1920*25)
GuiEditor.Fonts["Good"] = guiCreateFont("Data/Bold.ttf",screenW/1920*20)
GuiEditor.Fonts["VehTunes"] = guiCreateFont("Data/Bold.ttf",screenW/1920*15)
GuiEditor.Fonts["Small"] = guiCreateFont("Data/Bold.ttf",screenW/1920*15)
GuiEditor.Bg = guiCreateStaticImage(0.21953125298023,0.17000000178814,0.55,0.7,"Data/BG.png",true)
function SetBackgrandColor()
    if TuneSystemThem.BackGrandColor[5] == false then return end
    guiSetProperty(GuiEditor.Bg,"ImageColours","tl:"..TuneSystemThem.BackGrandColor[1].." tr:"..TuneSystemThem.BackGrandColor[2].." bl:"..TuneSystemThem.BackGrandColor[3].." br:"..TuneSystemThem.BackGrandColor[4])
end
SetBackgrandColor()
MotorSelectedGet = guiCreateLabel(0.5625,0.34285715222359,0.30000001192093,0.5,"Motore Entekhab Shode: None",true,GuiEditor.Bg)
GuiEditor.TunesElement.Lable["LableOfBG"] = guiCreateLabel(0,0.0125,1,1,"Tune-System | By Thunderking",true,GuiEditor.Bg)
guiSetFont(GuiEditor.TunesElement.Lable["LableOfBG"],GuiEditor.Fonts["Good"])
guiLabelSetHorizontalAlign(GuiEditor.TunesElement.Lable["LableOfBG"],"center")
GuiEditor.TunesElement.Scroll["LeftPanelScorll"] = guiCreateScrollPane(0.025, 0.11, 0.4, 0.5, true, GuiEditor.Bg)
GuiEditor.TunesElement.Scroll["moshtariVEhicleHandelings"] = guiCreateScrollPane(0.024147726595402,0.52142858505249, 0.3, 0.45, true, GuiEditor.Bg)
GuiEditor.TunesElement.Img["TuneButtonIMG"] = guiCreateStaticImage(0.77556818723679,0.86666667461395,0.2,0.1,"Data/Button.png",true,GuiEditor.Bg)
GuiEditor.TunesElement.Lable["TuneButtonlable"] = guiCreateLabel(0,0.15,1,1,"Tune",true,GuiEditor.TunesElement.Img["TuneButtonIMG"])
guiSetFont(GuiEditor.TunesElement.Lable["TuneButtonlable"],GuiEditor.Fonts["TitleFont"])
guiLabelSetHorizontalAlign(GuiEditor.TunesElement.Lable["TuneButtonlable"],"center")
GuiEditor.TunesElement.Img["TestButtonIMG"] = guiCreateStaticImage(0.5,0.86666667461395,0.2,0.1,"Data/Button.png",true,GuiEditor.Bg)
GuiEditor.TunesElement.Lable["TestButtonlable"] = guiCreateLabel(0,0.15,1,1,"Test",true,GuiEditor.TunesElement.Img["TestButtonIMG"])
guiSetFont(GuiEditor.TunesElement.Lable["TestButtonlable"],GuiEditor.Fonts["TitleFont"])
guiLabelSetHorizontalAlign(GuiEditor.TunesElement.Lable["TestButtonlable"],"center")
guiSetProperty(GuiEditor.Bg,"Visible","False")
for i=1,#RightSide.ComboBox do 
    GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]] = guiCreateComboBox(RightSide.ComboBox[i][2],RightSide.ComboBox[i][3],RightSide.ComboBox[i][4],RightSide.ComboBox[i][5],RightSide.ComboBox[i][1],RightSide.ComboBox[i][6],GuiEditor.Bg)
    for c=1,#RightSide.ComboBox[i][7] do 
        guiComboBoxAddItem(GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]],RightSide.ComboBox[i][7][c][1])
    end
    PositionRightPanelComBoxX,PositionRightPanelComBoxY = guiGetPosition(GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]],true)
    SizeRightPanelComBoxX,SizeRightPanelComBoxY = guiGetSize(GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]],true)
    guiSetPosition(GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]],PositionRightPanelComBoxX,PositionRightPanelComBoxY,true)
    guiSetSize(GuiEditor.TunesElement.ComboBox.RightPanel[RightSide.ComboBox[i][8]],SizeRightPanelComBoxX,SizeRightPanelComBoxY,true)
    PositionRightPanelComBoxX,PositionRightPanelComBoxY,SizeRightPanelComBoxX,SizeRightPanelComBoxY = nil , nil , nil , nil
end
for i=1,#RightSide.EditBox do 
    GuiEditor.TunesElement.Edit.RightPanel[RightSide.EditBox[i][9]] = guiCreateEdit(RightSide.EditBox[i][2],RightSide.EditBox[i][3],RightSide.EditBox[i][4],RightSide.EditBox[i][5],RightSide.EditBox[i][1],RightSide.EditBox[i][6],GuiEditor.Bg)
end
function DestoryLeftPanel()
    for i,v in pairs(GuiEditor.TunesElement.ComboBox.LeftPanel) do
        if isElement(GuiEditor.TunesElement.ComboBox.LeftPanel[i]) then guiComboBoxSetSelected(GuiEditor.TunesElement.ComboBox.LeftPanel[i],-1) guiComboBoxClear(GuiEditor.TunesElement.ComboBox.LeftPanel[i]) destroyElement(GuiEditor.TunesElement.ComboBox.LeftPanel[i]) end
    end
end
function CreateLeftPanel()
    DestoryLeftPanel()
    xx , yy = 0 , 0 
    for k,v in pairs(TuneComboBoxs) do 
        if #v ~= 0 then
            GuiEditor.TunesElement.ComboBox.LeftPanel[k] = guiCreateComboBox(0,yy,0.85,0.5,k,true,GuiEditor.TunesElement.Scroll["LeftPanelScorll"])
            for i=1,#v do 
                guiComboBoxAddItem(GuiEditor.TunesElement.ComboBox.LeftPanel[k],tostring(v[i][1]))
            end
            yy = yy + 0.2
        end
    end
end 
function DesotryTunesVehicleHandelinges()
    for i,v in pairs(GuiEditor.TunesElement.VehicleHnadelingesLable) do
        if isElement(GuiEditor.TunesElement.VehicleHnadelingesLable[i]) then destroyElement(GuiEditor.TunesElement.VehicleHnadelingesLable[i]) end
    end
end
function CreateTunesVehicleHandelinges()
    DesotryTunesVehicleHandelinges()
    vehicleTunesxx , vehicleTunesyy = 0.03,0.583
    for i,v in pairs(isVehicleHandelingesMoshtari) do
        GuiEditor.TunesElement.VehicleHnadelingesLable[i] = guiCreateLabel(vehicleTunesxx,vehicleTunesyy,1,0.1,i..": "..v,true,GuiEditor.TunesElement.Scroll["moshtariVEhicleHandelings"])
        vehicleTunesyy = vehicleTunesyy+0.1
        guiSetFont(GuiEditor.TunesElement.VehicleHnadelingesLable[i],GuiEditor.Fonts["VehTunes"])
    end
end
function CreateTuningPanel()
    CreateLeftPanel()
    CreateTunesVehicleHandelinges()
    guiSetProperty(GuiEditor.Bg,"Visible","True")
    showCursor(true)
end
addEvent("TuneSystem:OepnTuneningPanel",true)
addEventHandler("TuneSystem:OepnTuneningPanel",root,function(player,Tarf,VehID,VehicleHandeling,SuportedLeftPanel)
    if player == getLocalPlayer() then 
        RestTuneComboBoxs()
        isVehicleHandelingesMoshtari = {}
        for i=1,#SuportedLeftPanel do 
            upGradeSlotName = getVehicleUpgradeSlotName(SuportedLeftPanel[i])
            table.insert(TuneComboBoxs[upGradeSlotName],{SuportedLeftPanel[i]})
        end
        for i=1,#RightSide.EditBox do 
            guiSetText(GuiEditor.TunesElement.Edit.RightPanel[RightSide.EditBox[i][9]],RightSide.EditBox[i][1])
        end
        isVehicleHandelingesMoshtari["Differential"] = VehicleHandeling.driveType 
        isVehicleHandelingesMoshtari["Tormoz"] = VehicleHandeling.brakeDeceleration
        isVehicleHandelingesMoshtari["Charkhesh Farman"] = VehicleHandeling.steeringLock
        isVehicleHandelingesMoshtari["Vazn"] = VehicleHandeling.mass
        isVehicleHandelingesMoshtari["Vazn Dar Hengam Pich"] = VehicleHandeling.turnMass
        isVehicleHandelingesMoshtari["DragMultipler"] = VehicleHandeling.dragCoeff
        isVehicleHandelingesMoshtari["TractionMultipler"] = VehicleHandeling.tractionMultiplier
        isVehicleHandelingesMoshtari["TractionLoss"] = VehicleHandeling.tractionLoss
        isVehicleHandelingesMoshtari["Ertefa"] = VehicleHandeling.suspensionLowerLimit
        isVehicleHandelingesMoshtari["SuspensionHSDamping"] = VehicleHandeling.suspensionHighSpeedDamping
        isVehicleHandelingesMoshtari["SuspensionADMultipler"] = VehicleHandeling.suspensionAntiDiveMultiplier
        CreateTuningPanel()
        Moshtari , CarID = Tarf , VehID
    end
end)
ButClose = guiCreateStaticImage(0.85,0.02,0.1,0.04,"Data/Close.png",true,GuiEditor.Bg)
addEventHandler("onClientGUIClick",root,function()
    if source == ButClose then
		guiSetProperty(GuiEditor.Bg,"Visible","false")
        showCursor(false)
    elseif source == GuiEditor.TunesElement.Lable["TuneButtonlable"] then 
        for i,v in pairs(GuiEditor.TunesElement.ComboBox.LeftPanel) do
            if guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.LeftPanel[i]) ~= -1 then
                isTunesOnPanelRuned.isTune = true
                table.insert(isTunesOnPanelRuned.LeftPanel,{TuneComboBoxs[i][tonumber(guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.LeftPanel[i])+1)][1]})
            end
        end
        for index,value in pairs(GuiEditor.TunesElement.ComboBox.RightPanel) do 
            if guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.RightPanel[index]) ~= -1 then
                IndexIDForTuneRightPanel = FindIDByIndex(index,8)
                isTunesOnPanelRuned.isTune = true
                table.insert(isTunesOnPanelRuned.RightPanel,{RightSide.ComboBox[IndexIDForTuneRightPanel][8],RightSide.ComboBox[IndexIDForTuneRightPanel][7][tonumber(guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.RightPanel[index])+1)][4]})
                IndexIDForTuneRightPanel = nil
            end
        end
        for c,u in pairs(GuiEditor.TunesElement.Edit.RightPanel) do
            IndexIDForEditBoxRightPanel = FindIDByIndexEditBox(c,9)
            if tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) then
                if tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) > RightSide.EditBox[IndexIDForEditBoxRightPanel][10] and tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) < RightSide.EditBox[IndexIDForEditBoxRightPanel][11] then
                    isTunesOnPanelRuned.isTune = true
                    table.insert(isTunesOnPanelRuned.RightPanel,{RightSide.EditBox[IndexIDForEditBoxRightPanel][9],guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])})
                end
            end
        end
        if EngineSelected > 0 then isTunesOnPanelRuned.isTune = true end
        guiSetProperty(GuiEditor.Bg,"Visible","false")
        showCursor(false)
        if isTunesOnPanelRuned.isTune ~= true then outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Tune'e Entekhab Nashode Ya Gheyr Mojaz Ast!",0,0,0,true) return end 
        triggerServerEvent("TuneSystem:TuneVehicle",getLocalPlayer(),getLocalPlayer(),Moshtari,CarID,isTunesOnPanelRuned.LeftPanel,isTunesOnPanelRuned.RightPanel,EngineSelected)
        isTunesOnPanelRuned.LeftPanel = {} isTunesOnPanelRuned.RightPanel = {}
        isTunesOnPanelRuned.isTune = false
		IndexIDForTuneRightPanel = false
    elseif source == GuiEditor.TunesElement.Lable["TestButtonlable"] then 
        for i,v in pairs(GuiEditor.TunesElement.ComboBox.LeftPanel) do
            if guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.LeftPanel[i]) ~= -1 then
                isTunesOnPanelRuned.isTune = true
                table.insert(isTunesOnPanelRuned.LeftPanel,{TuneComboBoxs[i][tonumber(guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.LeftPanel[i])+1)][1]})
            end
        end
        for index,value in pairs(GuiEditor.TunesElement.ComboBox.RightPanel) do 
            if guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.RightPanel[index]) ~= -1 then
                IndexIDForTuneRightPanel = FindIDByIndex(index,8)
                isTunesOnPanelRuned.isTune = true
                table.insert(isTunesOnPanelRuned.RightPanel,{RightSide.ComboBox[IndexIDForTuneRightPanel][8],RightSide.ComboBox[IndexIDForTuneRightPanel][7][tonumber(guiComboBoxGetSelected(GuiEditor.TunesElement.ComboBox.RightPanel[index])+1)][4]})
                IndexIDForTuneRightPanel = nil
            end
        end
        for c,u in pairs(GuiEditor.TunesElement.Edit.RightPanel) do 
            IndexIDForEditBoxRightPanel = FindIDByIndexEditBox(c,9)
            if tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) then
                if tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) > RightSide.EditBox[IndexIDForEditBoxRightPanel][10] and tonumber(guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])) < RightSide.EditBox[IndexIDForEditBoxRightPanel][11] then
                    isTunesOnPanelRuned.isTune = true
                    table.insert(isTunesOnPanelRuned.RightPanel,{RightSide.EditBox[IndexIDForEditBoxRightPanel][9],guiGetText(GuiEditor.TunesElement.Edit.RightPanel[c])})
                end
            end
        end
        guiSetProperty(GuiEditor.Bg,"Visible","false")
        showCursor(false)
        if isTunesOnPanelRuned.isTune ~= true then outputChatBox(TuneSystemThem.outputChatBoxColor[1].."[Tune-System]#ffffff: Tune'e Entekhab Nashode Ast !",0,0,0,true) return end 
        triggerServerEvent("TuneSystem:Test",getLocalPlayer(),getLocalPlayer(),Moshtari,isTunesOnPanelRuned.LeftPanel,isTunesOnPanelRuned.RightPanel)
        isTunesOnPanelRuned.LeftPanel = {} isTunesOnPanelRuned.RightPanel = {}
        isTunesOnPanelRuned.isTune = false
    end
end)
Engine_1 = guiCreateStaticImage(0.453125,0.12857143580914,0.15000000596046,0.20000000298023,"Data/Engine_1.png",true,GuiEditor.Bg)
Engine_2 = guiCreateStaticImage(0.63636362552643,0.12857143580914,0.14999997615814,0.20000000298023,"Data/Engine_2.png",true,GuiEditor.Bg)
Engine_3 = guiCreateStaticImage(0.82528406381607,0.12857143580914,0.14999997615814,0.20000000298023,"Data/Engine_3.png",true,GuiEditor.Bg)
guiSetFont(MotorSelectedGet,GuiEditor.Fonts["Small"])
guiLabelSetHorizontalAlign(MotorSelectedGet,"center")
addEventHandler("onClientGUIClick",root,function()
    if source == Engine_1 then 
        guiSetText(MotorSelectedGet,"Motore Entekhab Shode: Super")
        EngineSelected = 1 
    elseif source == Engine_2 then 
        guiSetText(MotorSelectedGet,"Motore Entekhab Shode: Medium")
        EngineSelected = 2
    elseif source == Engine_3 then 
        guiSetText(MotorSelectedGet,"Motore Entekhab Shode: Ultra")
        EngineSelected = 3
    end
end)

addEventHandler("onClientMouseEnter", getRootElement(), function()
	if (source == ButClose) then
		guiSetAlpha(ButClose,0.5)
	elseif (source == GuiEditor.TunesElement.Img["TestButtonIMG"]) then
		guiSetAlpha(GuiEditor.TunesElement.Img["TestButtonIMG"],0.5)
	elseif (source == GuiEditor.TunesElement.Img["TuneButtonIMG"]) then
		guiSetAlpha(GuiEditor.TunesElement.Img["TuneButtonIMG"],0.5)
	end
end)
addEventHandler("onClientMouseLeave", getRootElement(), function()
	if (source == ButClose) then
		guiSetAlpha(ButClose,1)
	elseif (source == GuiEditor.TunesElement.Img["TestButtonIMG"]) then
		guiSetAlpha(GuiEditor.TunesElement.Img["TestButtonIMG"],1)
	elseif (source == GuiEditor.TunesElement.Img["TuneButtonIMG"]) then
		guiSetAlpha(GuiEditor.TunesElement.Img["TuneButtonIMG"],1)
	end
end)