
-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --

txd = engineLoadTXD ( "Model/files/posto.txd" )
engineImportTXD ( txd, 1900 )
col = engineLoadCOL ( "Model/files/posto.col" )
engineReplaceCOL ( col, 1900 )
dff = engineLoadDFF ( "Model/files/posto.dff" )
engineReplaceModel ( dff, 1900 )

txd = engineLoadTXD ( "Model/files/stuff.txd" )
engineImportTXD ( txd, 1903 )
col = engineLoadCOL ( "Model/files/stuff.col" )
engineReplaceCOL ( col, 1903 )
dff = engineLoadDFF ( "Model/files/stuff.dff" )
engineReplaceModel ( dff, 1903 )

txd = engineLoadTXD ( "Model/files/food.txd" )
engineImportTXD ( txd, 956 )
col = engineLoadCOL ( "Model/files/food.col" )
engineReplaceCOL ( col, 956 )
dff = engineLoadDFF ( "Model/files/food.dff" )
engineReplaceModel ( dff, 956 )

txd = engineLoadTXD ( "Model/files/door.txd" )
engineImportTXD ( txd, 1502 )
dff = engineLoadDFF ( "Model/files/door.dff" )
engineReplaceModel ( dff, 1502 )
col = engineLoadCOL ( "Model/files/door.col" )
engineReplaceCOL ( col, 1502 )

txd = engineLoadTXD ( "Model/files/MiniBank.txd" )
engineImportTXD ( txd, 1902 )
dff = engineLoadDFF ( "Model/files/MiniBank.dff" )
engineReplaceModel ( dff, 1902 )
col = engineLoadCOL ( "Model/files/MiniBank.col" )
engineReplaceCOL ( col, 1902 )

-- -- -- -- -- -- -- -- -- -- -- -- [Thunderking] -- -- -- -- -- -- -- -- -- -- -- --