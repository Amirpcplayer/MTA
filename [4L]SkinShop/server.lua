local accSys = exports["[4L]Accounts"]

addEvent("takeMoneyForSkin", true)
addEventHandler("takeMoneyForSkin", root,
    function(model, money)
        takePlayerMoney(source, money)
		setElementData(source,"pGenderSkin",model)
        setElementModel(source, model)
		exports["[4L]Notification"]:addNotification(source, "Ba Movafaghiat Skin Shoma Be ["..model.."] Set Shod", "success")
	end
)

--[[local marker = createMarker(2244.486328125,-1665.0947265625,14.4765625,"cylinder",3,255,255,255,0)
addEventHandler("onMarkerHit",marker,function(thePlayer)
	pGender = accSys:GetPlayerData(thePlayer,"pGender")
	setElementData(thePlayer,"pGenderSkin",pGender)
end)]]

addEventHandler("onPlayerLoggedIn",getRootElement(),function()
	setElementData(source,"pGenderSkin",accSys:GetPlayerData(source,"pGender"))
end)

addEventHandler("onResourceStart",getRootElement(),function()
    for index,allpl in ipairs(getElementsByType("player")) do
        if getElementData(allpl,"loggedIn") == true then    
            setElementData(allpl,"pGenderSkin",accSys:GetPlayerData(allpl,"pGender"))
        end
    end
end)

addEventHandler("onPlayerQuit",getRootElement(),function()
	accSys:SetPlayerData(source,"pGender",getElementData(source,"pGenderSkin"))
end)