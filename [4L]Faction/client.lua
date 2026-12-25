setDevelopmentMode(true)
local sx,sy = guiGetScreenSize()
local px,py = 144,90
local x,y =  (sx/px), (sy/py)

khodezone ={
    {1150.4775390625, -1384.837890625, 0.0, 100, 94, 100},
    {1576.12890625, 1781.6796875, 0.0, 70, 80, 100}
}

function ShowColSystem()
    for i, _ in ipairs(khodezone) do
        zona_verde = createColCuboid(khodezone[i][1], khodezone[i][2], khodezone[i][3], khodezone[i][4], khodezone[i][5], khodezone[i][6])
        radar_verde = createRadarArea(khodezone[i][1], khodezone[i][2], khodezone[i][4], khodezone[i][5], 0, 255, 0, 100)
        addEventHandler("onClientColShapeHit", zona_verde, function(hitPlayer)
            if getElementType(hitPlayer) == "player" then
                setPedWeaponSlot(hitPlayer, 0)
                cambiarControlesPlayer(false)
                addEventHandler("onClientRender", getRootElement(), mostrarTexto)
                addEventHandler("onClientPlayerDamage", hitPlayer, quitarDano)
            end
        end)
        addEventHandler("onClientColShapeLeave", zona_verde, function(hitPlayer)
            if getElementType(hitPlayer) == "player" then
                cambiarControlesPlayer(true)
                removeEventHandler("onClientRender", getRootElement(), mostrarTexto)
                removeEventHandler("onClientPlayerDamage", hitPlayer, quitarDano)
            end
        end)
    end
end
addCommandHandler("showcol", ShowColSystem)

function cambiarControlesPlayer(status)
    toggleControl("fire", status)
    toggleControl("next_weapon", status)
    toggleControl("previous_weapon", status)
    toggleControl("aim_weapon", status)
    toggleControl("vehicle_fire", status)
    toggleControl("vehicle_secondary_fire", status)
end

function mostrarTexto()
    dxDrawText("Estas en Zona Segura", x*292, y*644, x*1176, y*695, tocolor(0,255,0,255), 1.6, "sans", "center", "center", false, false, true, false, false)
end

function quitarDano()
    cancelEvent()
end
