echo ::group::Build/Env test

call "%~dp0\check-env.bat" PHP_DIR TYPE_ID configure_args
if errorlevel 1 exit /b %ERRORLEVEL%

echo ::endgroup::
echo ::group::Build/Configure

perl "%~dp0\patch-conf.pl" --type-id "%TYPE_ID%" "%GH_WORKSPACE%\php-dev\script\phpize.js"
call phpize
if errorlevel 1 exit /b %ERRORLEVEL%
call configure.bat --with-prefix=%PHP_DIR% %configure_args%
if errorlevel 1 exit /b %ERRORLEVEL%
perl -pi .\msvc_mod_make.pl Makefile

echo ::endgroup::
echo ::group::Build/Make

nmake /nologo
if errorlevel 1 exit /b %ERRORLEVEL%

echo ::endgroup::
echo ::group::Build/Install

nmake /nologo /n install
nmake /nologo install

echo ::endgroup::
echo ::group::Build/Miscellaneous

REM Remove placeholders in changelog
perl -pi -e "$_ = '' if (/^\[Unreleased\]/../^-?$/)" CHANGELOG.md
dos2unix CHANGELOG.md

echo ::endgroup::
