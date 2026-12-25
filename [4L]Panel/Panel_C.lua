-- 4L F1 - rebuilt against the supplied 1920x1080 reference video.
-- Place the supplied Files/ directory inside this resource.
local sw, sh = guiGetScreenSize()
local sx, sy = sw / 1920, sh / 1080
local function X(v) return v * sx end
local function Y(v) return v * sy end
local C = {
 white=tocolor(245,245,250,255), muted=tocolor(166,165,181,255),
 purple=tocolor(137,66,242,255), green=tocolor(66,220,133,255),
 gold=tocolor(255,195,54,255), dark=tocolor(17,18,31,245),
 row=tocolor(29,30,45,245), blue=tocolor(39,145,239,255),
 red=tocolor(185,38,53,255), transparent=tocolor(255,255,255,255)
}
local ui = {open=false,page="home",stats={},spawn=1,level=1,refCode=0,rewards={},referrals={},scroll=0}
local font = {}
local tex = {}
local function loadAssets()
 local images = {
  bg="Files/shared/bg.png", logo="Files/shared/rs.png", account="Files/shared/account.png",
  wallet="Files/shared/wallet.png", donor="Files/shared/topdonate.png", avatar="Files/shared/avatar_bg.png",
  avatarOverlay="Files/shared/avatar_overlay.png", membership="Files/shared/membership.png",
  khedmat="Files/shared/khedmat.png", memberIcon="Files/shared/membership_icon_active.png",
  khedmatIcon="Files/shared/khedmat_icon_active.png", exit="Files/shared/exit.png",
  stats="Files/shared/sb_stats.png", shop="Files/shared/sb_shop.png", setting="Files/shared/sb_setting.png",
  levels="Files/shared/sb_levelreward.png", referral="Files/shared/sb_refreward.png",
  walletIcon="Files/shared/wallet_icon.png", licenses="Files/stats/licenses.png",
  licensesIcon="Files/stats/licenses_icon.png", robp="Files/stats/robp.png",
  robpIcon="Files/stats/robp_icon.png", gameplay="Files/stats/gameplay.png",
  gameA="Files/stats/gameplay_icon_a.png", gameB="Files/stats/gameplay_icon_b.png",
  gameC="Files/stats/gameplay_icon_c.png", info="Files/setting/info.png",
  spawn="Files/setting/spawn.png", shopBG="Files/shop/shop.png", shopBox="Files/shop/box.png",
  shopBuy="Files/shop/buy.png", levelBG="Files/LevelBG.png", levelBox="Files/LevelBox.png",
  levelBack="Files/LevelBack.png", money="Files/shared/reward_money.png", gold="Files/shared/reward_gold.png",
  bLeft="Files/banner/bleft_1.png", bMain="Files/banner/bmain_1.png",
  bDown="Files/banner/bdown_1.png", bMain2="Files/banner/bmain_2.png",
  bMain3="Files/banner/bmain_3.png", bMain4="Files/banner/bmain_4.png"
 }
 for k,p in pairs(images) do if fileExists(p) then tex[k]=dxCreateTexture(p,"argb",true,"clamp") end end
 font.reg=dxCreateFont("Files/fonts/Font.otf",Y(17)) or "default"
 font.bold=dxCreateFont("Files/fonts/FontB.otf",Y(19)) or "default-bold"
 font.small=dxCreateFont("Files/fonts/FontF.ttf",Y(14)) or "default"
end
local function image(k,x,y,w,h,alpha)
 if tex[k] then dxDrawImage(X(x),Y(y),X(w),Y(h),tex[k],0,0,0,tocolor(255,255,255,alpha or 255),true) end
end
local function path(p,x,y,w,h,alpha)
 if fileExists(p) then dxDrawImage(X(x),Y(y),X(w),Y(h),p,0,0,0,tocolor(255,255,255,alpha or 255),true) end
end
local function rect(x,y,w,h,c) dxDrawRectangle(X(x),Y(y),X(w),Y(h),c,true) end
local function text(t,x,y,w,h,c,size,f,align,clip)
 dxDrawText(tostring(t or "-"),X(x),Y(y),X(x+w),Y(y+h),c or C.white,size or 1,f or font.reg,align or "left","center",true,false,true,false)
end
local function hover(x,y,w,h)
 if not isCursorShowing() then return false end
 local cx,cy=getCursorPosition()
 return cx*1920>=x and cx*1920<=x+w and cy*1080>=y and cy*1080<=y+h
end
local function rounded(x,y,w,h,c)
 rect(x+5,y,w-10,h,c); rect(x,y+5,w,h-10,c)
end
local function button(t,x,y,w,h,active)
 rounded(x,y,w,h,active and tocolor(70,49,116,250) or (hover(x,y,w,h) and tocolor(61,56,84,250) or C.row))
 text(t,x,y,w,h,C.white,.84,font.bold,"center")
end
local function number(v) return tostring(v or 0):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","") end
local function avatarPath()
 local model=getElementModel(localPlayer)
 local p=":ID/Files/Avatars/"..tostring(model)..".png"
 if not fileExists(p) then p=":ID/Files/Avatars/0.png" end
 return p
end
local function header()
 -- The supplied reference has no extra bird/Rockstar logo in this position.
 image("exit",1612,94,187,84)
end
local function profile()
 image("avatar",170,193,161,161)
 path(avatarPath(),180,198,142,148)
 image("avatarOverlay",170,193,161,161)
 image("account",362,193,592,161)
 image("wallet",850,193,592,161)
 text("ID",378,216,40,22,C.muted,.75,font.small,"center")
 text(ui.refCode,378,235,40,26,C.white,.9,font.bold,"center")
 text(tostring(ui.stats[1] or getPlayerName(localPlayer)),474,214,260,36,C.white,1.15,font.bold)
 text("Level: "..tostring(ui.level).."   Membership: "..tostring(ui.stats[7] or "No").."   Play Time: "..tostring(ui.stats.playtime or "0"),362,266,575,26,C.muted,.78,font.reg)
 text(tostring(ui.stats.factionName or "Civilian").."   Rank: "..tostring(ui.stats.factionRank or "-").."   FP: "..tostring(ui.stats.fp or 0).."   FW: "..tostring(ui.stats.fw or 0),362,296,575,25,C.muted,.78,font.reg)
 image("walletIcon",840,215,116,106)
 text(getPlayerName(localPlayer).."'s Wallet",985,218,360,34,C.white,1.05,font.reg)
 text("Gold: "..tostring(ui.stats[6] or 0).." g   Cash: "..tostring(ui.stats[2] or "$0"),985,264,430,24,C.muted,.78,font.reg)
 text("Bank: "..tostring(ui.stats[3] or "$0"),985,294,430,24,C.muted,.78,font.reg)
 image("membership",1498,193,234,74)
 image("memberIcon",1504,196,68,68)
 text(tostring(ui.stats[7] or "No"),1572,228,150,25,C.white,.9,font.bold,"center")
 image("khedmat",1498,280,234,74)
 image("khedmatIcon",1504,282,68,68)
 -- Service status is not hardcoded; the supplied background already provides its visual label.
end
local function donorPanel()
 image("donor",170,379,318,509)
 -- Empty donor board: keep the supplied trophy artwork, never invent donor names or amounts.
 for i=1,7 do
  local yy=448+(i-1)*53
  path("Files/donate/"..i..".png",220,yy,27,34)
 end
end
local function rightNav()
 image("bLeft",1480,379,122,321)
 local items={{"stats","Stats",1607,407},{"setting","Setting",1607,522},{"shop","Shop",1607,638},{"levels","Level\nReward",1607,754},{"referral","Referral\nReward",1607,870}}
 for _,v in ipairs(items) do
  local active=ui.page==v[1]
  image(v[1],v[3],v[4],92,109,active and 255 or 185)
 end
end
local function bottomBanners()
 image("bDown",522,735,404,153)
 image("bMain",958,735,642,153)
end
local function home()
 image("licenses",522,379,437,190)
 image("licensesIcon",555,414,80,95)
 text("License records: "..tostring(ui.stats.licenseSummary or "Not available"),655,444,280,25,C.muted,.78,font.reg,"center")
 image("robp",522,588,437,112)
 image("robpIcon",560,597,66,80)
 text("Respect: "..tostring(ui.stats[8] or 0),650,630,275,24,C.muted,.82,font.reg,"center")
 text("Phone: "..tostring(ui.stats.phone or "-"),650,657,275,24,C.muted,.82,font.reg,"center")
 image("gameplay",985,379,447,321)
 image("gameA",1010,439,60,62)
 image("gameB",1010,553,60,62)
 image("gameC",1010,625,60,62)
 text("Register Date: "..tostring(ui.stats.register or "-"),1080,442,335,24,C.muted,.76,font.reg)
 text("Last Login: "..tostring(ui.stats.lastlogin or "-"),1080,472,335,24,C.muted,.76,font.reg)
 text("Age: "..tostring(ui.stats.age or "-"),1080,502,335,24,C.muted,.76,font.reg)
 text("Respect: "..tostring(ui.stats[8] or 0).."     Warns: "..tostring(ui.stats.warns or 0),1080,542,335,24,C.muted,.76,font.reg)
 text("Vehicle Slots: "..tostring(ui.stats.carSlots or 0),1080,572,335,24,C.muted,.76,font.reg)
 text("Phone: "..tostring(ui.stats.phone or "-"),1080,602,335,24,C.muted,.76,font.reg)
 text("Play Time: "..tostring(ui.stats.playtime or "-"),1080,642,335,24,C.muted,.76,font.reg)
 text("Faction: "..tostring(ui.stats.factionName or "Civilian"),1080,672,335,24,C.muted,.76,font.reg)
end
local function statsPage()
 image("licenses",522,379,437,190); image("licensesIcon",555,414,80,95)
 text("Respect: "..tostring(ui.stats[8] or 0),650,444,280,25,C.muted,.82,font.reg,"center")
 text("Phone: "..tostring(ui.stats.phone or "-"),650,474,280,25,C.muted,.82,font.reg,"center")
 text("Faction: "..tostring(ui.stats.factionName or "Civilian"),650,504,280,25,C.muted,.82,font.reg,"center")
 image("robp",522,588,437,112); image("robpIcon",560,597,66,80)
 text("Faction Punish: "..tostring(ui.stats.fp or 0),650,630,275,24,C.muted,.82,font.reg,"center")
 text("Faction Warn: "..tostring(ui.stats.fw or 0),650,657,275,24,C.muted,.82,font.reg,"center")
 image("gameplay",985,379,447,321)
 text("Register Date: "..tostring(ui.stats.register or "-"),1090,442,320,24,C.muted,.8,font.reg)
 text("Last Login: "..tostring(ui.stats.lastlogin or "-"),1090,472,320,24,C.muted,.8,font.reg)
 text("Age: "..tostring(ui.stats.age or "-"),1090,520,320,24,C.muted,.8,font.reg)
 text("Warns: "..tostring(ui.stats.warns or 0),1090,550,320,24,C.muted,.8,font.reg)
end
local shopItems={
 {"RockStar MemberShip","2,750 g","RockStarMemberShip"},{"No Wanted","1,149 g","ClearWanted"},
 {"Clear 30FP","2,499 g","Clear30FP"},{"Color Name","849 g","ColorName"},
 {"Vehicle Slot","1,999 g","VehicleSlot"},{"Passenger Slot","759 g","PassengerSlot"},
 {"Journey Speaker","759 g","JourneySpeaker"},{"Music Speaker 1 Month","27,999 g","Speaker_1Month"},
 {"Music Speaker Lifetime","200k g","Speaker_Lifetime"},{"Toy Slot","2,249 g","ToysSlot"},
 {"Boost Name","2,799 g","BoostName"},{"Clear 10FP","5,999 g","ClearLast10FP"},
 {"Force Unjail","4,299 g","ForceUnjail"},{"3x Friends Extra Slot","3,299 g","FriendSlot"}
}
local function shopPage()
 image("shopBG",522,379,920,321)
 for i,v in ipairs(shopItems) do
  local col=(i-1)%6; local row=math.floor((i-1)/6)
  local x=540+col*147; local y=405+row*94
  path("Files/items/cover/"..v[3]..".png",x,y,116,79)
  text(v[2],x-5,y+69,126,19,C.white,.72,font.bold,"center")
  path("Files/shop/buy.png",x+95,y+67,20,16)
 end
end
local spawnItems={
 {"Civilian","spawn_Civilian.png"},{"Faction / Family","spawn_FactionFamily.png"},
 {"House","spawn_House.png"},{"Last Location","spawn_LastLocation.png"}
}
local function settingsPage()
 image("info",522,379,326,321)
 local dxs=dxGetStatus() or {}
 local ver=getVersion() or {}
 text("MTA: "..tostring(ver.sortable or ver.number or "Unknown"),545,458,280,24,C.muted,.78,font.reg,"center")
 text("OS: "..tostring(ver.os or "Unknown"),545,490,280,24,C.muted,.78,font.reg,"center")
 text("GPU: "..tostring(dxs.VideoCardName or "Unknown"),545,522,280,24,C.muted,.72,font.reg,"center")
 text("VRAM: "..tostring(dxs.VideoCardRAM or "Unknown").." MB",545,554,280,24,C.muted,.78,font.reg,"center")
 text("Free VRAM: "..tostring(dxs.VideoMemoryFreeForMTA or "Unknown").." MB",545,586,280,24,C.muted,.78,font.reg,"center")
 text("Resolution: "..sw.." x "..sh,545,618,280,24,C.muted,.78,font.reg,"center")
 image("spawn",880,379,552,321)
 for i,v in ipairs(spawnItems) do
  local col=(i-1)%4; local row=math.floor((i-1)/4)
  local x=925+col*125; local y=455+row*116
  rounded(x,y,105,82,tocolor(28,29,45,230))
  path("Files/setting/"..v[2],x+22,y+7,61,55)
  text(v[1],x-4,y+59,113,21,C.white,.64,font.reg,"center")
  if ui.spawn==i then text("✓",x+77,y-6,23,23,C.green,1,font.bold,"center") end
 end
end
local function mainRender()
 dxDrawImage(0,0,sw,sh,tex.bg or "Files/shared/bg.png",0,0,0,C.transparent,true)
 header(); profile(); donorPanel(); rightNav(); bottomBanners()
 if ui.page=="home" then home()
 elseif ui.page=="stats" then statsPage()
 elseif ui.page=="shop" then shopPage()
 elseif ui.page=="setting" then settingsPage()
 end
end
local function levelRender()
 dxDrawImage(0,0,sw,sh,tex.bg or "Files/shared/bg.png",0,0,0,C.transparent,true)
 local x,y,w,h=680,170,560,740
 image("levelBG",x,y,w,h)
 image("levelBack",x+14,y+64,w-28,h-82)
 text("♜",x+20,y+10,36,36,C.white,1,font.bold,"center")
 text("Level Rewards",x+64,y+10,330,36,C.white,1.05,font.bold)
 button("×",x+w-50,y+15,30,30,false)
 rounded(x+20,y+72,w-40,100,tocolor(39,31,63,250))
 local nextLevel=math.floor((ui.level or 1)/5)*5+5
 local nextReward
 for _,r in ipairs(ui.rewards) do if tonumber(r.level)==nextLevel then nextReward=r break end end
 text(tostring(ui.level),x+38,y+82,72,72,C.white,1.65,font.bold,"center")
 text("Next Reward",x+120,y+82,220,20,C.muted,.76,font.reg)
 text("Level "..nextLevel,x+120,y+104,220,28,C.white,1.05,font.bold)
 if nextReward then
  text("$ "..number(nextReward.money),x+355,y+82,155,24,C.green,.95,font.bold,"right")
  text("● "..number(nextReward.gold).."g",x+355,y+108,155,24,C.gold,.95,font.bold,"right")
 end
 rect(x+120,y+145,w-165,8,tocolor(77,51,127,255))
 rect(x+145,y+166,(w-165)*((ui.level%5)/5),9,C.purple)
 for i,r in ipairs(ui.rewards) do
  local yy=y+190+(i-1)*55-ui.scroll
  if yy>=y+210 and yy<y+680 then
   rect(x+37,yy+8,3,45,C.purple)
   image("levelBox",x+58,yy,w-90,46)
   rounded(x+15,yy+3,36,36,C.purple)
   text(r.level,x+15,yy+3,36,36,C.white,.83,font.bold,"center")
   image("money",x+76,yy+7,28,28)
   text("$"..number(r.money),x+108,yy,w*.34,46,C.muted,.88,font.bold)
   image("gold",x+280,yy+7,28,28)
   text(number(r.gold).."g",x+312,yy,w*.28,46,C.muted,.88,font.bold)
   text(r.claimed and "✓" or (ui.level>=r.level and "●" or "○"),x+w-72,yy,30,46,r.claimed and C.green or C.muted,1,font.bold,"center")
  end
 end
end
local function referralRender()
 dxDrawImage(0,0,sw,sh,tex.bg or "Files/shared/bg.png",0,0,0,C.transparent,true)
 image("levelBack",190,120,1620,870)
 text("Close  X",1645,32,170,60,C.white,1.45,font.bold,"right")
 image("levelBack",210,245,485,740)
 image("levelBack",730,132,1008,853)
 text("REFERRAL LIST",260,220,385,65,C.white,1.5,font.bold,"center")
 text("Code Maaref Shoma",420,304,230,38,C.white,.9,font.bold,"center")
 text(tostring(ui.refCode),420,344,230,52,C.muted,1.4,font.bold,"center")
 text("Player Name",260,442,300,35,C.muted,.85,font.bold,"center")
 text("Level",570,442,90,35,C.muted,.85,font.bold,"center")
 for i,p in ipairs(ui.referrals) do
  local yy=493+(i-1)*70
  if yy<940 then
   image("levelBox",250,yy,300,58); image("levelBox",565,yy,78,58)
   text(p.name,260,yy,280,58,C.white,.84,font.bold,"center")
   text(p.level,565,yy,78,58,C.white,.95,font.bold,"center")
  end
 end
 text("REFERRAL REWARD",820,112,800,65,C.white,1.5,font.bold,"center")
 text("Your Referrals: "..#ui.referrals.." ( #"..#ui.referrals.." Level: "..tostring(ui.referrals[1] and ui.referrals[1].level or 0).." )",830,174,790,38,C.muted,.9,font.bold,"center")
 text("Hengami Ke Doostani Ke Code Maaref Shomara Zadan (Referral ID) Be Level 4 Beresan\nBaraye Shoma Be Onvane Karbaran Zir Majmooe Shenakhte Mishavand Va Ba Tavajoh Be\nTedad Haye Moshakhas Shoma Jayze Daryaft Mikonid.",790,220,900,92,C.white,.82,font.reg,"center")
 local rewards={{"3,500,000$","1 Nafar","100%"},{"250 Gold","2 Nafar","100%"},{"3,750,000$ + 300 Gold","3 Nafar","100%"},{"Samand","4 Nafar","0%"}}
 local icons={"Files/shared/reward_money.png","Files/shared/reward_gold.png","Files/shared/reward_money.png","Files/items/VehicleSlot.png"}
 for i,r in ipairs(rewards) do
  local yy=336+(i-1)*158-ui.scroll
  if yy>300 and yy<900 then
   image("levelBox",815,yy,145,128); path(icons[i],835,yy+15,105,95)
   image("levelBox",985,yy,495,74); text(r[1],990,yy,485,74,C.white,.94,font.bold,"center")
   image("levelBox",985,yy+82,220,46); text(r[2],985,yy+82,220,46,C.white,.85,font.bold,"center")
   image("levelBox",1220,yy+82,255,46); text(r[3],1220,yy+82,255,46,C.white,.85,font.bold,"center")
   button(i<=#ui.referrals and "CLAIMED" or "LOCKED",1500,yy+40,145,52,i<=#ui.referrals)
  end
 end
end
local function render()
 if not ui.open then return end
 if ui.page=="levels" then levelRender()
 elseif ui.page=="referral" then referralRender()
 else mainRender() end
end
local function refresh()
 triggerServerEvent("requestDataFromServer",localPlayer)
 triggerServerEvent("F1:requestRewards",localPlayer)
 triggerServerEvent("F1:requestReferrals",localPlayer)
end
local function openPanel()
 if ui.open then return end
 ui.open=true; ui.page="home"; ui.scroll=0
 showCursor(true); showChat(false); setPlayerHudComponentVisible("radar",false)
 setElementData(localPlayer,"disAll",true)
 refresh()
end
local function closePanel()
 if not ui.open then return end
 ui.open=false; showCursor(false); showChat(true); setPlayerHudComponentVisible("radar",true)
 setElementData(localPlayer,"disAll",false)
end
addEvent("SendDataToClientForStats",true)
addEventHandler("SendDataToClientForStats",localPlayer,function(player,statsData)
 local d=statsData and statsData[player]; if not d then return end
 ui.stats=d
 ui.refCode=tonumber(d[4]) or 0; ui.level=tonumber(d[5]) or 1
end)
addEvent("F1:receiveRewards",true)
addEventHandler("F1:receiveRewards",root,function(level,rows) ui.level=tonumber(level) or ui.level; ui.rewards=rows or {} end)
addEvent("F1:receiveReferrals",true)
addEventHandler("F1:receiveReferrals",root,function(rows) ui.referrals=rows or {} end)
addEvent("F1SetSpawn",true)
addEventHandler("F1SetSpawn",root,function(v) ui.spawn=(tonumber(v) or 0)+1 end)
local function setPage(p)
 ui.page=p; ui.scroll=0
 if p=="levels" then triggerServerEvent("F1:requestRewards",localPlayer)
 elseif p=="referral" then triggerServerEvent("F1:requestReferrals",localPlayer) end
end
addEventHandler("onClientClick",root,function(b,s,cx,cy)
 if not ui.open or b~="left" or s~="down" then return end
 -- onClientClick supplies absolute screen pixels (not normalized cursor coordinates).
 local mx,my=cx/sx,cy/sy
 if ui.page=="levels" then
  if mx>1160 and mx<1240 and my<240 then closePanel(); return end
  for i,r in ipairs(ui.rewards) do
   local yy=360+(i-1)*55-ui.scroll
   if mx>=1170 and mx<=1265 and my>=yy and my<=yy+52 and not r.claimed and ui.level>=r.level then triggerServerEvent("F1:claimReward",localPlayer,r.level); return end
  end
  return
 elseif ui.page=="referral" then if mx>1600 and my<110 then setPage("home") end; return end
 if mx>1600 and my<200 then closePanel(); return end
 local nav={{"stats",1607,407},{"setting",1607,522},{"shop",1607,638},{"levels",1607,754},{"referral",1607,870}}
 for _,v in ipairs(nav) do if mx>=v[2] and mx<=v[2]+92 and my>=v[3] and my<=v[3]+109 then setPage(v[1]); return end end
 if ui.page=="shop" then
  local ids={"RockStarMemberShip","ClearWanted","ClearFP","ColorName","CarSlot","PassengerSlot","JourneySpeaker","SpeakerMonth","SpeakerYear","ToysSlot","BoostName","ClearLast10FP","ForceUnjail","FriendSlot"}
  for i=1,#shopItems do
   local col=(i-1)%6; local row=math.floor((i-1)/6); local x=540+col*147; local y=405+row*94
   if mx>=x and mx<=x+116 and my>=y and my<=y+85 then
    local action=ids[i]
    if action=="ColorName" then triggerServerEvent("ColorName",localPlayer,localPlayer); if exports["[4L]Cpicker2"] then exports["[4L]Cpicker2"]:openPicker(localPlayer,"#ffffff","Change Color Name") end
    elseif action=="CarSlot" or action=="ClearFP" or action=="SpeakerMonth" or action=="SpeakerYear" then triggerServerEvent(action,localPlayer,localPlayer)
    end
    return
   end
  end
 elseif ui.page=="setting" then
  for i=1,#spawnItems do
   local col=(i-1)%4; local row=math.floor((i-1)/4); local x=925+col*125; local y=455+row*116
   if mx>=x and mx<=x+105 and my>=y and my<=y+82 then
    ui.spawn=i
    local ev=({"Civilian","Faction","House","LastLocation"})[i]
    triggerServerEvent(ev,localPlayer); return
   end
  end
 end
end)
addEventHandler("onClientKey",root,function(key,press)
 if not ui.open or not press then return end
 if key=="mouse_wheel_down" then ui.scroll=math.min(ui.scroll+63,math.max(0,#ui.rewards*63-520))
 elseif key=="mouse_wheel_up" then ui.scroll=math.max(0,ui.scroll-63)
 elseif key=="escape" then closePanel(); cancelEvent() end
end)
bindKey("F1","down",function() if ui.open then closePanel() else openPanel() end end)
addEventHandler("onClientRender",root,render)
addEventHandler("onClientResourceStart",resourceRoot,loadAssets)
addEventHandler("onClientResourceStop",resourceRoot,function()
 if ui.open then showCursor(false); showChat(true); setPlayerHudComponentVisible("radar",true); setElementData(localPlayer,"disAll",false) end
 for _,v in pairs(tex) do if isElement(v) then destroyElement(v) end end
 for _,v in pairs(font) do if isElement(v) then destroyElement(v) end end
end)
