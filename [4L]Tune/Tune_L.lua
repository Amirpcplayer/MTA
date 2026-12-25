TuneComboBoxs = {}
TuneComboBoxs["Hood"] = {}
TuneComboBoxs["Vent"] = {}
TuneComboBoxs["Spoiler"] = {}
TuneComboBoxs["Sideskirt"] = {}
TuneComboBoxs["Front Bullbars"] = {}
TuneComboBoxs["Rear Bullbars"] = {}
TuneComboBoxs["Headlights"] = {}
TuneComboBoxs["Roof"] = {}
TuneComboBoxs["Nitro"] = {}
TuneComboBoxs["Hydraulics"] = {}
TuneComboBoxs["Stereo"] = {}
TuneComboBoxs["Unknown"] = {}
TuneComboBoxs["Wheels"] = {}
TuneComboBoxs["Exhaust"] = {}
TuneComboBoxs["Front Bumper"] = {}
TuneComboBoxs["Rear Bumper"] = {}
TuneComboBoxs["Misc"] = {}
function RestTuneComboBoxs()
    TuneComboBoxs["Hood"] = {}
    TuneComboBoxs["Vent"] = {}
    TuneComboBoxs["Spoiler"] = {}
    TuneComboBoxs["Sideskirt"] = {}
    TuneComboBoxs["Front Bullbars"] = {}
    TuneComboBoxs["Rear Bullbars"] = {}
    TuneComboBoxs["Headlights"] = {}
    TuneComboBoxs["Roof"] = {}
    TuneComboBoxs["Nitro"] = {}
    TuneComboBoxs["Hydraulics"] = {}
    TuneComboBoxs["Stereo"] = {}
    TuneComboBoxs["Unknown"] = {}
    TuneComboBoxs["Wheels"] = {}
    TuneComboBoxs["Exhaust"] = {}
    TuneComboBoxs["Front Bumper"] = {}
    TuneComboBoxs["Rear Bumper"] = {}
    TuneComboBoxs["Misc"] = {}
end
RightSide = {
	Engines =  {
		-- Price,Mechanic,+Sorat,+Shetab
		{"Medium",530000,30000,"maxVelocity","engineAcceleration",40,3}, -- Done
		{"Super",800000,50000,"maxVelocity","engineAcceleration",60,4}, -- Done
		{"Ultra",1000000,70000,"maxVelocity","engineAcceleration",80,5}, -- Done
	},
	ComboBox = {
		{"Differential",0.45596590638161,0.42380952835083,0.22301134467125,0.27857142686844,true,{
			{"Differential: FWD",100000,20000,"rwd"}, -- Done
			{"Differential: RWD",100000,20000,"fwd"}, -- Done
			{"Differential: AWD",500000,30000,"awd"}, -- Done
		},"driveType"},
		{"Tormoz",0.69034093618393,0.42380952835083,0.234375,0.27857145667076,true,{
			{"Tormoz: +10",120000,20000,10}, -- Done
			{"Tormoz: +15",130000,30000,15}, -- Done
			{"Tormoz: +20",140000,40000,20}, -- Done
		},"brakeDeceleration"},
		{"Charkhesh Farman",0.45596590638161,0.48333331942558,0.22301134467125,0.27857145667076,true,{
			{"Farman: +30",120000,20000,30}, -- Done
			{"Farman: +35",175000,25000,35}, -- Done
			{"Farman: +40",230000,30000,40}, -- Done
		},"steeringLock"},

	},
	EditBox = {
		{"Drag Multipler",0.45028409361839,0.6238095164299,0.2201704531908,0.066666670143604,true,230000,30000,"dragCoeff",-1,3}, -- Done
		{"Traction Multipler",0.69460225105286,0.6238095164299,0.234375,0.066666670143604,true,135000,30000,"tractionMultiplier",-1,3}, -- Done
		{"Traction Loss",0.45028409361839,0.69761902093887,0.2201704531908,0.066666670143604,true,110000,30000,"tractionLoss",-1,3},  -- Done
		{"Ertefa",0.69460225105286,0.69761902093887,0.234375,0.066666670143604,true,85000,15000,"suspensionLowerLimit",-1,3},  -- Done
		{"Suspension HS Damping",0.69460225105286,0.76904761791229,0.234375,0.066666670143604,true,220000,30000,"suspensionHighSpeedDamping",-1,3}, -- Done
		{"Suspension A-D Multipler",0.45028409361839,0.76904761791229,0.2201704531908,0.066666670143604,true,220000,30000,"suspensionAntiDiveMultiplier",-1,3}, -- Done
	}
}
outPutchatBoxes = {
    {"Lotfan Fild Ha Ra Be Sorat Add Vared Konid ! "},
    {"In Meghdar Gheyre Mojaz Mibashad !"},
}
TuneSystemThem = {
	outputChatBoxColor = {"#9c9c9c"},
	BackGrandColor = {"FF9c9c9c","FF9c9c9c","009c9c9c","009c9c9c",false}, -- False off True On
}