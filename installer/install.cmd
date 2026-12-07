@echo off
setlocal
chcp 65001 >nul
set "QUIET_ARG="
if /I "%CLSKILL_QUIET%"=="1" set "QUIET_ARG=-Quiet"
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install_CL-Skill.ps1" %QUIET_ARG%
exit /b %ERRORLEVEL%
