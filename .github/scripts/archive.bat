echo ::group::Env test

call "%~dp0\check-env.bat" GH_WORKSPACE PHP_DIR basename ARC_NAME
if errorlevel 1 exit /b %ERRORLEVEL%

echo ::endgroup::
echo ::group::Archive

REM set files=%PHP_DIR%\ext\%basename%.dll repo\README.md repo\LICENSE
REM zip -j9 %ARC_NAME% %files%

cd %PHP_DIR%\ext
7z a %GH_WORKSPACE%\%ARC_NAME% %basename%.dll
if errorlevel 1 exit /b %ERRORLEVEL%

cd %GH_WORKSPACE%\repo
7z a %GH_WORKSPACE%\%ARC_NAME% CHANGELOG.md LICENSE README.md stubs
if errorlevel 1 exit /b %ERRORLEVEL%

echo ::endgroup::

echo arc_name=%ARC_NAME%>> %GITHUB_OUTPUT%
