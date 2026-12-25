addCommandHandler( "poop",
	function( thePlayer )	
	if ( getElementInterior(thePlayer) ~= 0 ) then
			outputChatBox("#ff0000✖️ #ffffffInja Nemishe In Karo Anjam Dad!", thePlayer, 255, 255, 255, true)
		return false
	end
	if isPedOnGround (thePlayer) then
	if not isPedInVehicle(thePlayer) then
		if getElementData(thePlayer,"tazepoop") ~= true then
		
			--for _,p in ipairs (getElementsByType("player")) do
				triggerClientEvent("syncSong", resourceRoot, thePlayer)
			--end
			
			setElementData(thePlayer,"tazepoop",true)
			x, y, z = getElementPosition( thePlayer )
			setPedAnimation( thePlayer, "ped", "cower", 3000, false, true, false )
			local int =  getElementInterior(thePlayer)
			local dim = getElementDimension ( thePlayer )
			PP = createObject ( 2814, x, y, z-0.8, 0, 0, 180 )
			setTimer( function ( )
		    destroyElement(PP)
			end, 60000, 1)
			outputChatBox("["..getPlayerName(thePlayer).."] Ba In Ridanet Server Ro Ziba Kardi :>", thePlayer , 140, 98, 10)
			setElementDimension(PP,dim)
			setElementInterior(PP,int)

			
			setTimer( function ( )
				setElementData(thePlayer,"tazepoop",nil)
			end, 600000, 1)
		end
	else
	outputChatBox("#ff0000✖️ #ffffffDakhel Khodro Nemishe Poop Kard!", thePlayer, 255, 255, 255, true)
	end
	else
		outputChatBox("#ff0000✖️ #ffffff Baraye in Kar Bayad Roye Zamin Bashid!", thePlayer, 255, 255, 255, true)
	end
		
		
	end
)

   
--createRadarArea ( 183.58984375,-2414.1875,280, 280, 255, 255, 255, 175 )                  
--createRadarArea ( 183.58984375,-2414.1875,280, 280, 0, 255, 0, 175 ) 
--createBlip ( [, int icon = 0, int size = 2, int r = 255, int g = 0, int b = 0, int a = 255, int ordering = 0, float visibleDistance = 16383.0, element visibleTo = getRootElement( ) ] )