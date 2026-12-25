function newLog(LogText,LogTitle)
	if LogTitle and LogText then
		local time = getRealTime()
		local Hour = time.hour
		local Minute = time.minute
		local Second = time.second
        local Day = time.monthday
		local Month = time.month
		local Year = time.year
		local Logs = xmlLoadFile("Log.xml")
		xmlNodeSetValue (xmlCreateChild(Logs, ""..LogTitle..""), ""..LogText.." | ( "..Hour.." : "..Minute.." : "..Second.." ) | ( "..Year.." / "..Month.." / "..Day.." ) " )
		outputDebugString(""..LogTitle.." : "..LogText.."")
		xmlSaveFile(Logs)
		xmlUnloadFile(Logs)
	end
end