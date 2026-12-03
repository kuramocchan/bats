@echo off
chcp 65001 >nul

taskkill /IM chrome.exe >nul 2>&1

set /a n=0
:wait
tasklist /FI "IMAGENAME eq chrome.exe" 2>nul | find /I "chrome.exe" >nul
if errorlevel 1 goto done

set /a rem=10-n
echo Chrome終了待機中... 強制終了まで残り %rem% 秒

set /a n+=1
if %n% geq 10 (
  taskkill /F /IM chrome.exe >nul 2>&1
  timeout /t 2 /nobreak >nul
  goto done
)
timeout /t 1 /nobreak >nul
goto wait

:done
set "UD=%LOCALAPPDATA%\Google\Chrome\User Data"

for /d %%P in ("%UD%\Default" "%UD%\Profile *") do (
  for %%F in (
    "History" "History-journal"
    "Visited Links"
  ) do (
    del /f /q "%%~P\%%~F" >nul 2>&1
  )
)

echo 完了しました。
pause