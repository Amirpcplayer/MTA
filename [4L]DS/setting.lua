accSys = exports["[4L]Accounts"]
miscSys = exports["[4L]Core"]
adminSys = exports["[4L]Staff"]
mysql = exports["[4L]Accounts"]
notfSys = exports["[4L]Notification"]
rentsys = exports["[4L]Rent"]
logSys = exports["[4L]Log"]

function RegisterCommand(Command,Function)
	addCommandHandler(Command,Function,false,false)
end