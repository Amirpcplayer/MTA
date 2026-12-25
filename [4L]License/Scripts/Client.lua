-------------------
---- Main Page ----
-------------------
local screenW, screenH = guiGetScreenSize()
Main = guiCreateStaticImage((screenW - 512) / 2, (screenH - 630) / 2, 512, 630, "Files/Main.png", false)
StartExam = guiCreateStaticImage(150, 220, 218, 87, "Files/StartCar.png", false, Main)
--RulesButton = guiCreateStaticImage(150, 200, 218, 87, "Files/Click.png", false, Main)
MainClose = guiCreateStaticImage(150, 330, 218, 87, "Files/Close.png", false,Main)
guiSetProperty(Main, "Visible", "false")

------------------------
---- Exam Questions ----
------------------------

Exam = guiCreateStaticImage((screenW - 512) / 2, (screenH - 630) / 2, 512, 630, "Files/Main.png", false)
ELabel1 = guiCreateLabel(29, 256, 463, 47, "", false, Exam)
EFont = guiCreateFont("Files/Font.ttf", 18)
guiSetFont(ELabel1, EFont)
guiLabelSetColor(ELabel1, 240, 143, 6)
guiLabelSetHorizontalAlign(ELabel1, "left", true)
guiLabelSetVerticalAlign(ELabel1, "center")
ELabel2 = guiCreateLabel(29, 318, 463, 47, "", false, Exam)
guiSetFont(ELabel2, EFont)
guiLabelSetColor(ELabel2, 240, 143, 6)
guiLabelSetHorizontalAlign(ELabel2, "left", true)
guiLabelSetVerticalAlign(ELabel2, "center")
ELabel3 = guiCreateLabel(29, 365, 463, 47, "", false, Exam)
guiSetFont(ELabel3, EFont)
guiLabelSetColor(ELabel3, 240, 143, 6)
guiLabelSetHorizontalAlign(ELabel3, "left", true)
guiLabelSetVerticalAlign(ELabel3, "center")
ELabel4 = guiCreateLabel(29, 412, 463, 47, "", false, Exam)
guiSetFont(ELabel4, EFont)
guiLabelSetColor(ELabel4, 240, 143, 6)
guiLabelSetHorizontalAlign(ELabel4, "left", true)
guiLabelSetVerticalAlign(ELabel4, "center")
ELabel5 = guiCreateLabel(29, 459, 463, 47, "", false, Exam)
guiSetFont(ELabel5, EFont)
guiLabelSetColor(ELabel5, 240, 143, 6)
guiLabelSetHorizontalAlign(ELabel5, "left", true)
guiLabelSetVerticalAlign(ELabel5, "center")
EBack = guiCreateStaticImage(174, 551, 170, 57, "Files/Back.png", false, Exam)
guiSetProperty(Exam, "Visible", "false")

-----------------------
----- Result Page -----
-----------------------

Result = guiCreateStaticImage((screenW - 512) / 2, (screenH - 630) / 2, 512, 630, "Files/Main.png", false)
RDone = guiCreateStaticImage(177, 550, 161, 60, "Files/Close.png", false, Result)
PassedOrFailed = guiCreateStaticImage((512 - 247) / 2, (630 - 128) / 2, 247, 128, "Files/Passed.png", false, Result)
Results = guiCreateLabel(30, 404, 462, 127, "Ghalat: 85 Sahih: 25 ", false, Result)
RFont = guiCreateFont("Files/Font.ttf", 39)
guiSetFont(Results, RFont)
guiLabelSetColor(Results, 240, 143, 6)
guiLabelSetHorizontalAlign(Results, "center", false)
guiLabelSetVerticalAlign(Results, "center")
guiSetProperty(Result, "Visible", "false")

---------------------
---- Scriptiring ----
---------------------

ExamType = 1
NowSoal = 0
RightAnswer = 0
RightAnswers = 0
ExamPassed = 0

local CarQuestionsTable = {
	{ "Soal: Estefade az Nitro Dar Shahr:" , "(1) Azad Ast" , "(2) Khalaf Ast" , "(3) Eshkali Nadarad" , "(4) Ejbari Ast" , 2 },
	{ "Soal: Bayad Hamishe az Kodam Taraf'e Khiaban Beranid" , "(1) Rast" , "(2) Chap" , "(3) Az har Taraf Ke Bekhahim" , "(4) Hichkodam" , 1 },
	{ "Roshan Boodan Cheragh Haye Vasile Naqlie Dar Shab:" , "(1) Jarime Darad" , "(2) Delbekhah Ast" , "(3) Ejbari Ast" , "(4) Khalaf Ast" , 3 },
	{ "Soal: Hade Aghal Fasele Mojaz Ba Vasile Naqlie Joloii Dar Khiaban Cheghadr Ast?" , "(1) 1 Metr" , "(2) 2 Metr" , "(3) 3 Metr" , "(4) 4 Metr" , 3 },
	{ "Soal: Hengame Daryafte Payam Az Tarafe Police Bayad Che Kard?" , "(1) Javgir Shod Va Sorat Ro Ziad Kard" , "(2) Bayad Aheste Kenare Khiaban Istad" , "(3) Bi Tavajohi Kard" , "(4) Tarsid va Farar Kard" , 2 },
	{ "Soal: Harekaat'e Marpich Dar Khiaban:" , "(1) Takhalof Ast" , "(2) Ehtemale Khesarate Maali Va Jaani Darad" , "(3) Jarime Darad" , "(4) Hame Mavared" , 4 },
	{ "Soal: Soal: Haghe Taghadom Dar Khiaban Ba Kist?" , "(1) Khodro Haye Dolati" , "(2) Khodro Haye Faction Ha" , "(3) Khodro Haye Sport" , "(4) Khanoom Ha" , 1 },
	{ "Soal: Hade Aksar Sorat'e Mojaz Dar Shahr Cheghadr Ast?" , "(1) 80" , "(2) 100" , "(3) 120" , "(4) 140" , 3 },
	{ "Soal: Bastan Kamarband'e Imeni Hengam'e Ranandegi:" , "(1) Khalaf Ast" , "(2) Jarime Darad" , "(3) Eshkali Nadarad" , "(4) Ejbari Ast" , 4 },
	{ "Soal: Hade Aksar Sorat Mojaz Dar Otuban Cheghadr Ast?" , "(1) 100" , "(2) 180" , "(3) 200" , "(4) 300" , 3 },
}

local BikeQuestionsTable = {
	{ "Soal: Takcharkh Zadan Dar Shahr:" , "(1) Azad Ast" , "(2) Khalaf Ast" , "(3) Eshkali Nadarad" , "(4) Ejbari Ast" , 2 },
	{ "Soal: Bayad Hamishe az Kodam Taraf'e Khiaban Beranid" , "(1) Rast" , "(2) Chap" , "(3) Az har Taraf Ke Bekhahim" , "(4) Hichkodam" , 1 },
	{ "Roshan Boodan Cheragh Haye Vasile Naqlie Dar Shab:" , "(1) Jarime Darad" , "(2) Delbekhah Ast" , "(3) Ejbari Ast" , "(4) Khalaf Ast" , 3 },
	{ "Soal: Hade Aghal Fasele Mojaz Ba Vasile Naqlie Joloii Dar Khiaban Cheghadr Ast?" , "(1) 1 Metr" , "(2) 2 Metr" , "(3) 3 Metr" , "(4) 3 Metr" , 3 },
	{ "Soal: Hengame Daryafte Payam Az Tarafe Police Bayad Che Kard?" , "(1) Javgir Shod Va Sorat Ro Ziad Kard" , "(2) Bayad Aheste Kenare Khiaban Istad" , "(3) Bi Tavajohi Kard" , "(4) Tarsid va Farar Kard" , 2 },
	{ "Soal: Harekaat'e Marpich Dar Khiaban:" , "(1) Takhalof Ast" , "(2) Ehtemale Khesarate Maali Va Jaani Darad" , "(3) Jarime Darad" , "(4) Hame Mavared" , 4 },
	{ "Soal: Soal: Haghe Taghadom Dar Khiaban Ba Kist?" , "(1) Khodro Haye Dolati" , "(2) Khodro Haye Faction Ha" , "(3) Khodro Haye Sport" , "(4) Khanoom Ha" , 1 },
	{ "Soal: Hade Aksar Sorat'e Mojaz Dar Shahr Cheghadr Ast?" , "(1) 80" , "(2) 100" , "(3) 120" , "(4) 140" , 3 },
	{ "Soal: Gozashtan Kolah'e Imeni Hengam'e Ranandegi:" , "(1) Khalaf Ast" , "(2) Jarime Darad" , "(3) Eshkali Nadarad" , "(4) Ejbari Ast" , 4 },
	{ "Soal: Hade Aksar Sorat Mojaz Dar Otuban Cheghadr Ast?" , "(1) 100" , "(2) 180" , "(3) 200" , "(4) 300" , 3 },
}


local MatQuestionsTable = {
	{ "Soal: Dar Che Sharayeti /CreateGun Mojaz Ast?" , "(1) Dar Event" , "(2) Dar Zendan" , "(3) Dar Paintball" , "(4) Dar War" , 4 },
	{ "Soal: Hadaghal Levele Morede Niaz Baraye Jam Kardan Mat Kodam Ast?" , "(1) Level 3" , "(2) Level 5" , "(3) Level 10" , "(4) Level 15" , 2 },
	{ "Soal: ID Gun M4 Kodam Ast?" , "(1) 24" , "(2) 38" , "(3) 31" , "(4) 50" , 3 },
	{ "Soal: Azaye Kodom Faction Tavasote FBI Baraye Mat Bazresi Nemishavad?" , "(1) Medic" , "(2) Mafia" , "(3) Hitman" , "(4) Mechanic" , 2 },
	{ "Soal: ID Gun Deagle Kodam Ast?" , "(1) 24" , "(2) 38" , "(3) 31" , "(4) 50" , 1 },
	{ "Soal: Dar Che Zamani Material Daryaft Mikonid?" , "(1) Dar Hale Sleep" , "(2) Dar Hale Namaz Khondan" , "(3) Dar Hengame /sellmat" , "(4) Dar Hengame /buymat" , 3 },
	{ "Soal: Dashtan Material Baraye Kodam Faction Mojaz Nist!" , "(1) Department & Medic" , "(2) Mafia" , "(3) Mechanic" , "(4) News Reporter" , 1 },
	{ "Soal: ID Gun Uzi Kodam Ast?" , "(1) 31" , "(2) 38" , "(3) 24" , "(4) 28" , 4 },
	{ "Soal: Tir Andazi Dar Kodam Mantaghe Gheir Mojaz Ast?" , "(1) Grove Street" , "(2) Turfe Mafia" , "(3) Civilian Spawn" , "(4) Paint Ball" , 3 },
	{ "Soal: ID Gun AK-47 Kodam Ast?" , "(1) 30" , "(2) 31" , "(3) 24" , "(4) 28" , 1 },
}

local GunQuestionsTable = {
	{ "Soal: Dar Che Makani Haml Aslahe Gheir Mojaz Ast?" , "(1) Makan Haye Dolati" , "(2) HQ Haye Mafia" , "(3) Paintball" , "(4) Dar Turf" , 1 },
	{ "Soal: Kodam Gun Dar Gun Shop Mojod Nemibashad?" , "(1) M4" , "(2) MiniGun" , "(3) Rocket Launcher" , "(4) Gozine 2 & 3" , 4 },
	{ "Soal: ID Gun M4 Kodam Ast?" , "(1) 24" , "(2) 38" , "(3) 31" , "(4) 50" , 3 },
	{ "Soal: Kodom Gun Range Bishtari Dare?" , "(1) Mp5" , "(2) Rifle" , "(3) M4" , "(4) Pistol" , 2 },
	{ "Soal: ID Gun Deagle Kodam Ast?" , "(1) 24" , "(2) 38" , "(3) 31" , "(4) 50" , 1 },
	{ "Soal: Kodam Rahe Daryaft Gun Nist?" , "(1) Kharid Az GunShop" , "(2) Creategun Ba Material" , "(3) Daryafte Gun Az Faction" , "(4) Dar Hengame /buymat" , 3 },
	{ "Soal: Tedade Wanted Hamle Aslahe Cheghad Ast?" , "(1) 1 Wanted" , "(2) 2 Wanted" , "(3) 3 Wanted" , "(4) 4 Wanted" , 3 },
	{ "Soal: ID Gun Uzi Kodam Ast?" , "(1) 31" , "(2) 38" , "(3) 24" , "(4) 28" , 4 },
	{ "Soal: Tir Andazi Dar Kodam Mantaghe Gheir Mojaz Ast?" , "(1) Grove Street" , "(2) Turfe Mafia" , "(3) Civilian Spawn" , "(4) Paint Ball" , 3 },
	{ "Soal: ID Gun AK-47 Kodam Ast?" , "(1) 30" , "(2) 31" , "(3) 24" , "(4) 28" , 1 },
}

function UpDateQuestion ()
	if ExamType == 1 then
		guiSetText ( ELabel1, CarQuestionsTable[NowSoal][1])
		guiSetText ( ELabel2, CarQuestionsTable[NowSoal][2])
		guiSetText ( ELabel3, CarQuestionsTable[NowSoal][3])
		guiSetText ( ELabel4, CarQuestionsTable[NowSoal][4])
		guiSetText ( ELabel5, CarQuestionsTable[NowSoal][5])
		RightAnswer = CarQuestionsTable[NowSoal][6]
	elseif ExamType == 2 then
		guiSetText ( ELabel1, BikeQuestionsTable[NowSoal][1])
		guiSetText ( ELabel2, BikeQuestionsTable[NowSoal][2])
		guiSetText ( ELabel3, BikeQuestionsTable[NowSoal][3])
		guiSetText ( ELabel4, BikeQuestionsTable[NowSoal][4])
		guiSetText ( ELabel5, BikeQuestionsTable[NowSoal][5])
		RightAnswer = BikeQuestionsTable[NowSoal][6]
	end
end

function FinishExam ()
	guiSetProperty(Exam, "Visible", "False")
	guiSetProperty(Result, "Visible", "True")
	if RightAnswers > 6 then
		guiStaticImageLoadImage ( PassedOrFailed, "Files/Passed.png" )
		triggerServerEvent( "StartExamAmali", getLocalPlayer(), getLocalPlayer() , ExamType )
		guiSetText ( Results,"Sahih: "..RightAnswers.."\n Ghalat: "..( 10 - RightAnswers).."" )
	else
		guiStaticImageLoadImage ( PassedOrFailed, "Files/Failed.png" )
	guiSetText ( Results,"Sahih: "..RightAnswers.."\n Ghalat: "..( 10 - RightAnswers).."" )
	end
	ExamType = 0
	NowSoal = 0
	RightAnswer = 0
	RightAnswers = 0
	ExamPassed = 0
end

addEventHandler("onClientGUIClick", getRootElement(),
function ()
	if source == MainClose then
		guiSetProperty(Main, "Visible", "False")
		showCursor(false)
	elseif source == StartExam then
		guiSetProperty(Main, "Visible", "False")
		guiSetProperty(Exam, "Visible", "True")
		NowSoal = 1
		UpDateQuestion()
	elseif source == EBack then
		guiSetProperty(Exam, "Visible", "False")
		guiSetProperty(Main, "Visible", "True")
	elseif source == ELabel2 then
		if RightAnswer == 1 then
			RightAnswers = RightAnswers + 1
		end
		if NowSoal ~= 10 then
			NowSoal = NowSoal + 1
			UpDateQuestion()
		else
			FinishExam()
		end
	elseif source == ELabel3 then
		if RightAnswer == 2 then
			RightAnswers = RightAnswers + 1
		end
		if NowSoal ~= 10 then
			NowSoal = NowSoal + 1
			UpDateQuestion()
		else
			FinishExam()
		end
	elseif source == ELabel4 then
		if RightAnswer == 3 then
			RightAnswers = RightAnswers + 1
		end
		if NowSoal ~= 10 then
			NowSoal = NowSoal + 1
			UpDateQuestion()
		else
			FinishExam()
		end
	elseif source == ELabel5 then
		if RightAnswer == 4 then
			RightAnswers = RightAnswers + 1
		end
		if NowSoal ~= 10 then
			NowSoal = NowSoal + 1
			UpDateQuestion()
		else
			FinishExam()
		end
	elseif source == RDone then
		guiSetProperty(Result, "Visible", "False")
		showCursor(false)
	end
end)

addEvent("StartExam",true)
addEventHandler("StartExam", root, 
function ( ExamTypeNumber )
	ExamType = ExamTypeNumber
	if ExamTypeNumber == 1 then
		guiStaticImageLoadImage ( Main, "Files/Main.png" )
		guiStaticImageLoadImage ( StartExam, "Files/StartCar.png" )
	elseif ExamTypeNumber == 2 then	
		guiStaticImageLoadImage ( Main, "Files/Main.png" )
		guiStaticImageLoadImage ( StartExam, "Files/StartBike.png" )
	end
	guiStaticImageLoadImage ( MainClose, "Files/Close.png" )
	showCursor(true)
	guiSetProperty(Main, "Visible", "true")
end)

