@echo off
setlocal
cd /d "%~dp0"
if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\java.exe" set "JAVA_HOME=%ProgramFiles%\Android\Android Studio\jbr"
if not defined ANDROID_HOME set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
if not exist "%ANDROID_HOME%\" goto nosdk
call gradlew.bat assembleDebug
if errorlevel 1 goto failed
copy /y "app\build\outputs\apk\debug\app-debug.apk" "TGE-Computer-Builder-v1.4-beta.apk" >nul
if errorlevel 1 goto failed
echo.
echo Done: %~dp0TGE-Computer-Builder-v1.4-beta.apk
pause
exit /b 0
:nosdk
echo Android SDK not found at "%ANDROID_HOME%". Open Android Studio once to install it.
pause
exit /b 1
:failed
echo.
echo The build failed. Copy the messages above to get help.
pause
exit /b 1
