-- 4L F1 panel rebuilt from the supplied reference video.
-- Extract F1_Original_Assets.zip into this resource so Files/ exists.
local sw,sh=guiGetScreenSize()
local scale=math.min(sw/1920,sh/1080)
local S=function(v) return v*scale end
local C={bg=tocolor(5,6,12,190),panel=tocolor(22,23,36,248),panel2=tocolor(31,32,48,248),line=tocolor(70,72,91,220),white=tocolor(245,245,250),muted=tocolor(155,160,180),purple=tocolor(145,75,240),green=tocolor(70,205,130),gold=tocolor(245,190,65),blue=tocolor(70,155,230)}
local ui={open=false,page="home",stats={},level=1,refCode=0,rewards={},referrals={}}
local tx={}
local font={}
local function load()
 local paths={bg="Files/shared/bg.png",sidebar="Files/shared/sidebar.png",account="Files/shared/account.png",wallet="Files/shared/wallet.png",avatar="Files/shared/avatar_bg.png",overlay="Files/shared/avatar_overlay.png",skyline="Files/shared/shared_skyline.png",exit="Files/shared/exit.png",exitHover="Files/shared/exit_hover.png",stats="Files/shared/sb_stats.png",shop="Files/shared/sb_shop.png",settings="Files/shared/sb_setting.png",levels="Files/shared/sb_levelreward.png",ref="Files/shared/sb_refreward.png",money="Files/shared/reward_money.png",gold="Files/shared/reward_gold.png"}
 for k,p in pairs(paths) do tx[k]=dxCreateTexture(p,"argb",true,"clamp") end
 font.reg=dxCreateFont("Files/fonts/Font.otf",S(15)) or "default"
 font.bold=dxCreateFont("Files/fonts/FontB.otf",S(17)) or "default-bold"
 font.small=dxCreateFont("Files/fonts/FontF.ttf",S(12)) or "default"
end
local function image(k,x,y,w,h) if tx[k] then dxDrawImage(x,y,w,h,tx[k],0,0,0,tocolor(255,255,255,255),true) end end
local function img(p,x,y,w,h) if fileExists(p) then dxDrawImage(x,y,w,h,p,0,0,0,tocolor(255,255,255,255),true) end end
local function box(x,y,w,h,c) dxDrawRectangle(x,y,w,h,c,true) end
local function label(t,x,y,w,h,c,s,f,a) dxDrawText(t,x,y,x+w,y+h,c,s or .8,f or font.reg,a or "left","center",true,false,true) end
local function inside(x,y,w,h,mx,my) return mx>=x and mx<=x+w and my>=y and my<=y+h end
local function cursor() if not isCursorShowing() then return -1,-1 end local x,y=getCursorPosition(); return x*sw,y*sh end
local function rounded(x,y,w,h,c) box(x+S(5),y,w-S(10),h,c); box(x,y+S(5),w,h-S(10),c) end
local function button(t,x,y,w,h,active)
 rounded(x,y,w,h,active and tocolor(86,48,135,245) or (inside(x,y,w,h,cursor()) and tocolor(52,47,70,250) or C.panel2))
 label(t,x,y,w,h,C.white,.78,font.bold,"center")
end
local function bounds() local w,h=S(1220),S(820); return (sw-w)/2,(sh-h)/2,w,h end
local nav={{"HOME","home","account"},{"STATS","stats","stats"},{"SHOP","shop","shop"},{"SETTINGS","settings","settings"},{"LEVEL REWARDS","levels","levels"},{"REFERRAL REWARD","referral","ref"}}
local function sidebar(x,y)
 image("sidebar",x,y,S(245),S(820))
 label("ROCKSTAR",x+S(20),y+S(18),S(205),S(40),C.white,1.08,font.bold,"center")
 label("ROLEPLAY",x+S(20),y+S(55),S(205),S(24),C.muted,.72,font.small,"center")
 for i,v in ipairs(nav) do local yy=y+S(130)+(i-1)*S(68); local hot=inside(x+S(12),yy,S(220),S(54),cursor())
  if ui.page==v[2] or hot then rounded(x+S(12),yy,S(220),S(54),ui.page==v[2] and tocolor(92,52,145,240) or tocolor(255,255,255,18)) end
  image(v[3],x+S(28),yy+S(13),S(28),S(28)); label(v[1],x+S(70),yy,S(155),S(54),ui.page==v[2] and C.white or C.muted,.76,font.bold)
 end
 label("4L ROLEPLAY  •  F1 MENU",x+S(15),y+S(770),S(215),S(24),C.muted,.6,font.small,"center")
end
local function card(title,value,x,y,w,h,accent)
 rounded(x,y,w,h,C.panel); box(x+S(12),y+S(13),S(3),h-S(26),accent or C.purple)
 label(title,x+S(26),y+S(6),w-S(38),S(25),C.muted,.66,font.small)
 label(tostring(value or "-"),x+S(26),y+S(31),w-S(38),h-S(34),C.white,.86,font.bold)
end
local function profile(x,y)
 rounded(x+S(270),y+S(95),S(915),S(155),C.panel)
 local skin=tonumber(getElementModel(localPlayer)) or 0
 local avatar=":ID/Files/Avatars/"..skin..".png"; if not fileExists(avatar) then avatar=":ID/Files/Avatars/0.png" end
 image("avatar",x+S(290),y+S(108),S(125),S(125)); img(avatar,x+S(300),y+S(112),S(105),S(118)); image("overlay",x+S(290),y+S(108),S(125),S(125))
 label(getPlayerName(localPlayer),x+S(440),y+S(110),S(360),S(38),C.white,1,font.bold)
 label("PLAYER ID  "..tostring(ui.refCode),x+S(440),y+S(150),S(300),S(25),C.muted,.72,font.small)
 label("REF CODE  "..tostring(ui.refCode),x+S(440),y+S(182),S(300),S(25),C.gold,.74,font.bold)
 image("wallet",x+S(835),y+S(112),S(320),S(118))
 label("WALLET",x+S(875),y+S(122),S(240),S(22),C.muted,.66,font.small)
 label("CASH  "..tostring(ui.stats[2] or "$0"),x+S(875),y+S(150),S(240),S(25),C.white,.78,font.bold)
 label("GOLD  "..tostring(ui.stats[6] or "0"),x+S(875),y+S(181),S(240),S(25),C.gold,.78,font.bold)
end
local function home(x,y)
 profile(x,y)
 local d={{"BANK",ui.stats[3]},{"LEVEL",ui.stats[5]},{"RESPECT",ui.stats[8]},{"MEMBERSHIP",ui.stats[7]},{"PHONE",ui.stats[9]},{"WARNS",ui.stats[10]}}
 for i,v in ipairs(d) do local col=(i-1)%3; local row=math.floor((i-1)/3); card(v[1],v[2],x+S(270)+col*S(310),y+S(270)+row*S(95),S(290),S(78),i==2 and C.gold or C.purple) end
 rounded(x+S(270),y+S(480),S(915),S(300),C.panel); label("QUICK ACCESS",x+S(292),y+S(492),S(300),S(30),C.white,.82,font.bold)
 for i,v in ipairs({{"STATS","stats"},{"SHOP","shop"},{"LEVEL REWARDS","levels"},{"REFERRAL","referral"}}) do button(v[1],x+S(292)+(i-1)*S(220),y+S(550),S(200),S(74),false) end
 image("skyline",x+S(285),y+S(655),S(880),S(110))
end
local function stats(x,y)
 local d={{"NAME",ui.stats[1]},{"CASH",ui.stats[2]},{"BANK",ui.stats[3]},{"REF ID",ui.refCode},{"LEVEL",ui.stats[5]},{"GOLD",ui.stats[6]},{"MEMBERSHIP",ui.stats[7]},{"RESPECT",ui.stats[8]},{"PHONE",ui.stats[9]},{"WARNS",ui.stats[10]},{"CAR SLOTS",ui.stats[11]}}
 for i,v in ipairs(d) do local col=(i-1)%3; local row=math.floor((i-1)/3); card(v[1],v[2],x+S(270)+col*S(310),y+S(105)+row*S(105),S(290),S(85),C.blue) end
end
local function shop(x,y)
 label("AVAILABLE ITEMS",x+S(275),y+S(100),S(400),S(30),C.white,.85,font.bold)
 local items={{"VEHICLE SLOT","1,600 GOLD","Files/items/VehicleSlot.png","CarSlot"},{"CLEAR 30 FP","400 GOLD","Files/items/Clear30FP.png","ClearFP"},{"COLOR NAME","500 GOLD","Files/items/ColorrName.png","ColorName"},{"SPEAKER 30 DAYS","5,000 GOLD","Files/items/Speaker_1Month.png","SpeakerMonth"},{"SPEAKER LIFETIME","35,000 GOLD","Files/items/Speaker_Lifetime.png","SpeakerYear"}}
 for i,v in ipairs(items) do local col=(i-1)%3; local row=math.floor((i-1)/3); local xx=x+S(275)+col*S(300); local yy=y+S(150)+row*S(285)
  rounded(xx,yy,S(275),S(260),C.panel); img(v[3],xx+S(42),yy+S(22),S(190),S(145)); label(v[1],xx+S(12),yy+S(170),S(250),S(30),C.white,.75,font.bold,"center"); label(v[2],xx+S(12),yy+S(200),S(250),S(24),C.gold,.68,font.small,"center"); button("BUY",xx+S(70),yy+S(228),S(135),S(25),false)
 end
end
local function settings(x,y)
 label("SPAWN LOCATION",x+S(275),y+S(105),S(400),S(30),C.white,.85,font.bold)
 local items={{"CIVILIAN","Files/setting/spawn_Civilian.png","Civilian"},{"FACTION","Files/setting/spawn_FactionFamily.png","Faction"},{"HOUSE","Files/setting/spawn_House.png","House"},{"LAST LOCATION","Files/setting/spawn_LastLocation.png","LastLocation"},{"JOURNEY","Files/setting/spawn_Journey.png","Journey"},{"PENTHOUSE","Files/setting/spawn_Penthouse.png","Penthouse"}}
 for i,v in ipairs(items) do local col=(i-1)%3; local row=math.floor((i-1)/3); local xx=x+S(275)+col*S(300); local yy=y+S(160)+row*S(230)
  rounded(xx,yy,S(275),S(205),C.panel); img(v[2],xx+S(45),yy+S(15),S(185),S(125)); label(v[1],xx+S(12),yy+S(143),S(250),S(24),C.white,.7,font.bold,"center"); button("SELECT",xx+S(70),yy+S(172),S(135),S(25),false)
 end
end
local function levels(x,y)
 rounded(x+S(275),y+S(100),S(890),S(100),C.panel); label("YOUR LEVEL  "..ui.level,x+S(300),y+S(112),S(260),S(30),C.white,.9,font.bold); label("Reach each milestone and claim its reward once.",x+S(300),y+S(150),S(600),S(25),C.muted,.66,font.small)
 for i,r in ipairs(ui.rewards) do local yy=y+S(220)+(i-1)*S(65); if yy>y+S(770) then break end
  rounded(x+S(275),yy,S(890),S(54),C.panel); label("LEVEL  "..r.level,x+S(295),yy,S(150),S(54),C.white,.72,font.bold)
  image("money",x+S(490),yy+S(13),S(28),S(28)); label(tostring(r.money).."$",x+S(525),yy,S(150),S(54),C.green,.7,font.bold)
  image("gold",x+S(700),yy+S(13),S(28),S(28)); label(tostring(r.gold).." GOLD",x+S(735),yy,S(150),S(54),C.gold,.7,font.bold)
  button(r.claimed and "CLAIMED" or (ui.level>=r.level and "CLAIM" or "LOCKED"),x+S(1000),yy+S(10),S(130),S(34),r.claimed)
 end
end
local function referral(x,y)
 rounded(x+S(275),y+S(100),S(890),S(105),C.panel); label("YOUR REFERRAL CODE",x+S(300),y+S(112),S(350),S(25),C.muted,.65,font.small); label(tostring(ui.refCode),x+S(300),y+S(140),S(350),S(42),C.gold,1.2,font.bold); button("COPY ID",x+S(960),y+S(132),S(150),S(42),false)
 label("REFERRAL LIST",x+S(280),y+S(225),S(400),S(30),C.white,.85,font.bold)
 for i,p in ipairs(ui.referrals) do local yy=y+S(270)+(i-1)*S(58); if yy>y+S(770) then break end
  rounded(x+S(275),yy,S(890),S(48),C.panel); label(p.name,x+S(295),yy,S(370),S(48),C.white,.72,font.reg); label("ID  "..p.id,x+S(720),yy,S(170),S(48),C.muted,.68,font.small); label("LEVEL  "..p.level,x+S(930),yy,S(180),S(48),C.green,.68,font.small)
 end
 if #ui.referrals==0 then label("No referrals linked yet. Use /ref [player ID] to link one.",x+S(300),y+S(330),S(800),S(40),C.muted,.75,font.small,"center") end
end
local function render()
 if not ui.open then return end
 local x,y,w,h=bounds(); box(0,0,sw,sh,C.bg); image("bg",x,y,w,h); sidebar(x,y)
 label(string.upper(ui.page=="home" and "PLAYER OVERVIEW" or ui.page),x+S(275),y+S(18),S(650),S(35),C.white,1.05,font.bold)
 label("F1  /  "..string.upper(ui.page),x+S(275),y+S(52),S(650),S(20),C.muted,.62,font.small)
 local ex=x+w-S(58); image(inside(ex,y+S(18),S(38),S(38),cursor()) and "exitHover" or "exit",ex,y+S(18),S(38),S(38))
 if ui.page=="home" then home(x,y) elseif ui.page=="stats" then stats(x,y) elseif ui.page=="shop" then shop(x,y) elseif ui.page=="settings" then settings(x,y) elseif ui.page=="levels" then levels(x,y) elseif ui.page=="referral" then referral(x,y) end
end
addEventHandler("onClientRender",root,render)
local function refresh() triggerServerEvent("requestDataFromServer",localPlayer); triggerServerEvent("F1:requestRewards",localPlayer); triggerServerEvent("F1:requestReferrals",localPlayer) end
local function open() if ui.open then return end; ui.open=true; ui.page="home"; showCursor(true); showChat(false); setPlayerHudComponentVisible("radar",false); setElementData(localPlayer,"disAll",true); refresh() end
local function close() if not ui.open then return end; ui.open=false; showCursor(false); showChat(true); setPlayerHudComponentVisible("radar",true); setElementData(localPlayer,"disAll",false) end
addEvent("SendDataToClientForStats",true); addEventHandler("SendDataToClientForStats",localPlayer,function(player,statsData) local d=statsData and statsData[player]; if not d then return end; for i=1,11 do ui.stats[i]=d[i] end; ui.refCode=tonumber(d[4]) or 0; ui.level=tonumber(d[5]) or 1 end)
addEvent("F1:receiveRewards",true); addEventHandler("F1:receiveRewards",root,function(level,rows) ui.level=tonumber(level) or ui.level; ui.rewards=rows or {} end)
addEvent("F1:receiveReferrals",true); addEventHandler("F1:receiveReferrals",root,function(rows) ui.referrals=rows or {} end)
local function changePage(p) ui.page=p; if p=="levels" then triggerServerEvent("F1:requestRewards",localPlayer) elseif p=="referral" then triggerServerEvent("F1:requestReferrals",localPlayer) end end
addEventHandler("onClientClick",root,function(b,s,cx,cy)
 if not ui.open or b~="left" or s~="down" or not cx then return end
 local mx,my=cx*sw,cy*sh; local x,y,w,h=bounds()
 if mx>x+w-S(65) and my<y+S(70) then close(); return end
 for i,v in ipairs(nav) do local yy=y+S(130)+(i-1)*S(68); if inside(x+S(12),yy,S(220),S(54),mx,my) then changePage(v[2]); return end end
 if ui.page=="home" then local pages={"stats","shop","levels","referral"}; for i,p in ipairs(pages) do local xx=x+S(292)+(i-1)*S(220); if inside(xx,y+S(550),S(200),S(74),mx,my) then changePage(p); return end end
 elseif ui.page=="shop" then local actions={"CarSlot","ClearFP","ColorName","SpeakerMonth","SpeakerYear"}; for i,a in ipairs(actions) do local col=(i-1)%3; local row=math.floor((i-1)/3); local xx=x+S(275)+col*S(300); local yy=y+S(150)+row*S(285); if inside(xx,yy,S(275),S(260),mx,my) then if a=="ColorName" then triggerServerEvent("ColorName",localPlayer,localPlayer); exports["[4L]Cpicker2"]:openPicker(localPlayer,"#ffffff","Change Color Name") else triggerServerEvent(a,localPlayer,localPlayer) end; return end end
 elseif ui.page=="settings" then local events={"Civilian","Faction","House","LastLocation","Journey","Penthouse"}; for i,a in ipairs(events) do local col=(i-1)%3; local row=math.floor((i-1)/3); local xx=x+S(275)+col*S(300); local yy=y+S(160)+row*S(230); if inside(xx,yy,S(275),S(205),mx,my) then triggerServerEvent(a,localPlayer,localPlayer); return end end
 elseif ui.page=="levels" then for i,r in ipairs(ui.rewards) do local yy=y+S(220)+(i-1)*S(65); if inside(x+S(995),yy,S(145),S(54),mx,my) and not r.claimed and ui.level>=r.level then triggerServerEvent("F1:claimReward",localPlayer,r.level); return end end
 elseif ui.page=="referral" and inside(x+S(950),y+S(125),S(170),S(55),mx,my) then setClipboard(tostring(ui.refCode or "")); return end
end)
bindKey("F1","down",function() if ui.open then close() else open() end end)
bindKey("escape","down",function() if ui.open then close(); cancelEvent() end end)
addEventHandler("onClientResourceStart",resourceRoot,load)
addEventHandler("onClientResourceStop",resourceRoot,function() if ui.open then showCursor(false); showChat(true); setPlayerHudComponentVisible("radar",true); setElementData(localPlayer,"disAll",false) end; for _,v in pairs(tx) do if isElement(v) then destroyElement(v) end end; for _,v in pairs(font) do if isElement(v) then destroyElement(v) end end end)
