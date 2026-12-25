-----------------------------------------------------
accSys = exports["[4L]Accounts"]
-----------------------------------------------------
function gps (thePlayer,cmd,...)
    if accSys:GetPlayerData(thePlayer,"pNumber") >= 1 then
        if accSys:GetPlayerData(thePlayer,"pLevel") >= 3 then
            if accSys:GetPlayerData(thePlayer,"pSharj") >= 100 then
                if accSys:GetPlayerData(thePlayer,"pEpic") >= 1 then
					if getElementData(thePlayer,"inGPS") == false then
	                    local x,y,z = getElementPosition( thePlayer )
                        local gblip = createBlip (x,y,z,0)
	                    outputChatBox("#00ff00[Tavajoh] #ffffffPlayer #b1b1b1"..getPlayerName(thePlayer).." #ffffffGPS Khod Ra Be Eshterak Gozasht! #00ff00(Ta 15 Saniye Digar Pak Mishavad)",root,255,255,255,true)
	                    setElementData(thePlayer,"inGPS",true)
						setTimer( function ()
	                    destroyElement(gblip)
	                    outputChatBox("#00ff00[Tavajoh] #ffffffGPS Pak Shod!",root,255,255,255,true)
	    	            end, 18000, 1)
						setTimer(function()
							setElementData(thePlayer,"inGPS",false)
						end,300000,1)
					else
						outputChatBox("#ff0000[Error] Shoma Be Tazegi GPS Be Eshterak Gozashtid Lotfan Kami Sabr Konid!",thePlayer,255,255,255,true)
					end
		        else
					outputChatBox("#ff0000[Error] Shoma VIP Nistid!",thePlayer,255,255,255,true)	
	            end	
			else
				outputChatBox("#ff0000[Error] Sharj Simcart Shoma Bayad Bishtar Az 100 Bashad Bashad!",thePlayer,255,255,255,true)	
	        end	
		else
			outputChatBox("#ff0000[Error] Level Shoma Bayad +3 Bashad!",thePlayer,255,255,255,true)	
	    end		
	else
		outputChatBox("#ff0000[Error] Shoma Simcart Nadarid!",thePlayer,255,255,255,true)	
	end	  
end
addCommandHandler("gps", gps)
-----------------------------------------------------

-----------------------------------------------------