setlocal enabledelayedexpansion

:loop
if "%1" == "" goto :end
set "name=%1"
if "!%name%!" == "" (
	echo %name% not set
	exit /b 1
)
echo %name%=!%name%!
shift /1
goto :loop
:end
exit /b
