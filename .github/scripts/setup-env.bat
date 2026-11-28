echo ::group::Setup/Env test

call "%~dp0\check-env.bat" GH_WORKSPACE TARGET_ISA VC_TOOLSET
if errorlevel 1 exit /b %ERRORLEVEL%

echo ::endgroup::
echo ::group::Setup/Configure

set "VSCMD_START_DIR=%CD%"
set __VSCMD_ARG_NO_LOGO=yes

echo ::endgroup::
echo ::group::Setup/VC setup

for /f "usebackq eol= delims=" %%F in (`vswhere -latest -property installationPath`) do (
	set VS_PATH=%%F
)
call "%VS_PATH%\VC\Auxiliary\Build\vcvarsall.bat" %TARGET_ISA% -vcvars_ver=%VC_TOOLSET%

echo ::endgroup::
echo ::group::Setup/PHP SDK setup

set PHP_SDK_RUN_FROM_ROOT=1
set "PHP_SDK_ROOT_PATH=%GH_WORKSPACE%\php-sdk"
call "%PHP_SDK_ROOT_PATH%\bin\phpsdk_setvars.bat"

echo ::endgroup::

exit /b %ERRORLEVEL%
