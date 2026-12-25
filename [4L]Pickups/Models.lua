local txd, dff, col
local pickup = "Models/Pickups/"

local modifications = {
	{pickup, "1274.txd", "1274.dff", false, 1274},
	{pickup, "1318.txd", "1318.dff", false, 1318},
	{pickup, "RangAbi.txd", "House.dff", false, 1272},
	{pickup, "RangSabz.txd", "House.dff", false, 1273},
	{pickup, "Mafia.txd", "Mafia.dff", false, 1860},
	{pickup, "GLogo.txd", "GLogo.dff", false, 1861},
}

function replaceModels()
	for i, v in pairs(modifications) do
		if v[2] then
			txd = engineLoadTXD(v[1] .. v[2])
			engineImportTXD(txd, v[5])
		end

		if v[3] then
			dff = engineLoadDFF(v[1] .. v[3])
			engineReplaceModel(dff, v[5])
		end

		if v[4] then
			col = engineLoadCOL(v[1] .. v[4])
			engineReplaceCOL(col, v[5])
		end
	end
end
addEventHandler("onClientResourceStart", resourceRoot, replaceModels)