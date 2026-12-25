local Player = getLocalPlayer()

function startclient ()
tekstura = engineLoadTXD("kmb_atmx.txd")
engineImportTXD(tekstura, 2942 )
engineImportTXD(tekstura, 2942 )

end 
addEventHandler( "onClientResourceStart", resourceRoot, startclient )