notfSys = exports["[4L]Notification"]


function sendPlayerMessage(Str,player)
	outputChatBox(tostring(Str),player,255,255,255,true)
end

local skinshopkeeper = createPed(46,330.916015625,169.75,1095.6328125)
setElementRotation(skinshopkeeper,0,0,90)
setElementInterior(skinshopkeeper,3)
setElementData(skinshopkeeper,"PedGM",true)
setElementFrozen(skinshopkeeper,true)


StartMarker = createMarker (329.9755859375,169.77734375,1095.6328125, "cylinder", 0.8,111,175,200,0 )
setElementInterior ( StartMarker, 3 )
addEventHandler("onMarkerHit",StartMarker,
function(hitElement,matchingDimension)
	if (hitElement and getElementType(hitElement) == "player" and not isPedInVehicle(hitElement)) then
		exports["[4L]Notification"]:addNotification(hitElement, "Baraye Khandan Tozihate Rob /robhelp Va Baraye Shoro Rob /rob" , '')
		
	end
end)

local bankPickup = createPickup(330.2373046875,169.8095703125,1095,3,1239,0)
setElementInterior(bankPickup,3)



-----------------------------------
------------------------------
addCommandHandler("robhelp",function(thePlayer,cmd)

sendPlayerMessage("#00FFE4[RobBank-Help]:#cccccc Help: #ffa500 Aval Leader Bayad Nazdik Dar Az :#00ACFF /rob #ffa500Estefade Konad!",thePlayer)
sendPlayerMessage("#00FFE4[RobBank-Help]:#cccccc Help: #ffa500 Sepas Baraye Hack Kardan Dar Az :#00ACFF /hack #ffa500Estefade Konad!",thePlayer)
sendPlayerMessage("#00FFE4[RobBank-Help]:#cccccc Help: #ffa500 Vaghti Residid Be Dare 2vom Az :#00ACFF /bomb #ffa500Estefade Konad!",thePlayer)
sendPlayerMessage("#00FFE4[RobBank-Help]:#cccccc Help: #ffa500 Va Vaghti Residid Be Dare 3vom Az :#00ACFF /hack2 #ffa500Estefade Konad!",thePlayer)
sendPlayerMessage("#00FFE4[RobBank-Help]:#cccccc Help: #FF0000  Va Sepas Pol Ra Bardashte Va Az Bank Kharej Shavid Va Savar Mashin Shode Va Be Jaii Ke To Map Alamat Gozari Shode Beravid",thePlayer)  

end)







function OneBot()
	local Shansi = math.random(1,9)
	if Shansi == 1 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Ertebat Ba Helper Az Dastoor #ffa500/helpme #ccccccEstefade Konid ))", root, 255, 255, 255, true)    
	elseif Shansi == 2 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Enteghal Kilid Mashin #ffa500/givekey #ccccccEstefade Konid ))", root, 255, 255, 255, true)   
	elseif Shansi == 3 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Taghir Recoil Khod Az Dastoor #ffa500/recoil #ccccccEstefade Konid ))", root, 255, 255, 255, true) 
	elseif Shansi == 4 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Leveup Kardan Az Dastoor #ffa500/buylevel #ccccccEstefade Konid ))", root, 255, 255, 255, true)
	elseif Shansi == 5 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Didan List Job Ha Az Dastoor #ffa500/locations #ccccccEstefade Konid ))", root, 255, 255, 255, true)
    elseif Shansi == 6 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Set Kardan Walkstyle Az Dastoor #ffa500/walkstyle #ccccccEstefade Konid ))", root, 255, 255, 255, true)		
	elseif Shansi == 7 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Benzin Zadan Az Dastoor #ffa500/fill #ccccccEstefade Konid ))", root, 255, 255, 255, true)
    elseif Shansi == 8 then
		outputChatBox("#cccccc(( #ffa500(**[By iAmirM]): #ccccccBaraye Be Eshterak Gozashtan GPS Az Dastoor #ffa500/gps #ccccccEstefade Konid #cccccc))", root, 255, 255, 255, true)	
	end
	setTimer( OneBot, math.random( 150000*2, 150000*2 ), 1 )
end

OneBot()