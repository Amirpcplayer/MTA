function hdGun(state) 
  if state == true then
    txd_S1 = engineLoadTXD("files/GunSkin/ak47.txd")
    engineImportTXD(txd_S1, 355)
    dff_S1 = engineLoadDFF("files/GunSkin/ak47.dff")
    engineReplaceModel(dff_S1, 355)
    txd_S2 = engineLoadTXD("files/GunSkin/desert_eagle.txd")
    engineImportTXD(txd_S2, 348)
    dff_S2 = engineLoadDFF("files/GunSkin/desert_eagle.dff")
    engineReplaceModel(dff_S2, 348)
	
	txd_S5 = engineLoadTXD("files/GunSkin/colt45.txd")
    engineImportTXD(txd_S5, 346)
    dff_S5 = engineLoadDFF("files/GunSkin/colt45.dff")
    engineReplaceModel(dff_S5, 346) 
	
    txd_S17 = engineLoadTXD("files/GunSkin/combat.txd")
    engineImportTXD(txd_S17, 351)
    dff_S17 = engineLoadDFF("files/GunSkin/combat.dff")
    engineReplaceModel(dff_S17, 351)
	  
	txd_S16 = engineLoadTXD("files/GunSkin/silenced.txd")
    engineImportTXD(txd_S16, 347)
    dff_S16 = engineLoadDFF("files/GunSkin/silenced.dff")
    engineReplaceModel(dff_S16, 347)


	txd_S7 = engineLoadTXD("files/GunSkin/m4.txd")
    engineImportTXD(txd_S7, 356)
    dff_S7 = engineLoadDFF("files/GunSkin/m4.dff")
    engineReplaceModel(dff_S7, 356) 
	
	txd_S8 = engineLoadTXD("files/GunSkin/micro_uzi.txd")
    engineImportTXD(txd_S8, 372)
    dff_S8 = engineLoadDFF("files/GunSkin/micro_uzi.dff")
    engineReplaceModel(dff_S8, 372) 
	
	txd_S9 = engineLoadTXD("files/GunSkin/mp5lng.txd")
    engineImportTXD(txd_S9, 353)
    dff_S9 = engineLoadDFF("files/GunSkin/mp5lng.dff")
    engineReplaceModel(dff_S9, 353) 
	
	txd_S10 = engineLoadTXD("files/GunSkin/rifle.txd")
    engineImportTXD(txd_S10, 357)
    dff_S10 = engineLoadDFF("files/GunSkin/rifle.dff")
    engineReplaceModel(dff_S10, 357) 
	
  	txd_S12 = engineLoadTXD("files/GunSkin/sawnoff.txd")
    engineImportTXD(txd_S12, 350)
    dff_S12 = engineLoadDFF("files/GunSkin/sawnoff.dff")
    engineReplaceModel(dff_S12, 350) 
	
	txd_S13 = engineLoadTXD("files/GunSkin/shotgspa.txd")
    engineImportTXD(txd_S13, 349)
    dff_S13 = engineLoadDFF("files/GunSkin/shotgspa.dff")
    engineReplaceModel(dff_S13, 349) 
	
	txd_S14 = engineLoadTXD("files/GunSkin/sniper.txd")
    engineImportTXD(txd_S14, 358)
    dff_S14 = engineLoadDFF("files/GunSkin/sniper.dff")
    engineReplaceModel(dff_S14, 358) 
	
	txd_S15 = engineLoadTXD("files/GunSkin/tec9.txd")
    engineImportTXD(txd_S15, 372)
    dff_S15 = engineLoadDFF("files/GunSkin/tec9.dff")
    engineReplaceModel(dff_S15, 372) 
  end
end