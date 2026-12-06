@echo off
setlocal EnableExtensions
title Windows 10/11 Repair Toolkit
color 09

rem ============================================================
rem Windows 10/11 Repair Toolkit
rem Menu-driven network repair, Windows repair, and maintenance.
rem Run as Administrator for the operations in this toolkit.
rem ============================================================

rem Request elevation when the script is not already elevated.
"%SystemRoot%\System32\fltmc.exe" >nul 2>&1
if errorlevel 1 (
    echo Administrator permission is required for these operations.
    echo Opening the UAC permission prompt...
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

goto MAIN

:MAIN
cls
echo ============================================================
echo                 WINDOWS REPAIR TOOLKIT
echo                   Windows 10 / 11
echo ============================================================
echo.
echo   [1] Network Repair
echo   [2] Windows Repair Toolkit (DISM / SFC)
echo   [3] File Cleanup and Maintenance
echo   [4] Exit
echo.
choice /c 1234 /n /m "Select a section [1-4]: "
if errorlevel 4 goto EXIT
if errorlevel 3 goto CLEAN_MENU
if errorlevel 2 goto WINDOWS_MENU
if errorlevel 1 goto NETWORK_MENU

goto MAIN

:NETWORK_MENU
cls
echo ============================================================
echo                     NETWORK REPAIR
echo ============================================================
echo.
echo   [1] Reset Winsock
echo   [2] Reset TCP/IP stack
echo   [3] Release IP address
echo   [4] Renew IP address
echo   [5] Flush DNS cache
echo   [6] Run ALL network repairs
echo   [7] Back to main menu
echo.
echo NOTE: Network resets can interrupt connectivity. Do not run
echo them during a remote session or important network activity.
echo A restart may be required after Winsock or TCP/IP resets.
echo.
choice /c 1234567 /n /m "Select an option [1-7]: "
if errorlevel 7 goto MAIN
if errorlevel 6 goto NET_ALL
if errorlevel 5 goto NET_DNS
if errorlevel 4 goto NET_RENEW
if errorlevel 3 goto NET_RELEASE
if errorlevel 2 goto NET_TCPIP
if errorlevel 1 goto NET_WINSOCK

goto NETWORK_MENU

:NET_WINSOCK
cls
echo Resetting Winsock...
echo Command: netsh winsock reset
echo.
netsh winsock reset
echo.
echo Winsock reset command finished. Restart Windows if requested.
pause
goto NETWORK_MENU

:NET_TCPIP
cls
echo Resetting the TCP/IP stack...
echo Command: netsh int ip reset
echo.
netsh int ip reset
echo.
echo TCP/IP reset command finished. Check any custom static IP settings
echo after the reset, and restart Windows if requested.
pause
goto NETWORK_MENU

:NET_RELEASE
cls
echo Releasing the current IP address...
echo Command: ipconfig /release
echo.
ipconfig /release
echo.
echo IP release command finished. Network connectivity may be interrupted
echo until an address is renewed.
pause
goto NETWORK_MENU

:NET_RENEW
cls
echo Requesting a new IP address...
echo Command: ipconfig /renew
echo.
ipconfig /renew
echo.
echo IP renewal command finished.
pause
goto NETWORK_MENU

:NET_DNS
cls
echo Clearing the DNS resolver cache...
echo Command: ipconfig /flushdns
echo.
ipconfig /flushdns
echo.
echo DNS cache flush command finished.
pause
goto NETWORK_MENU

:NET_ALL
cls
echo ============================================================
echo                 RUNNING ALL NETWORK REPAIRS
echo ============================================================
echo.
echo WARNING: This sequence can temporarily disconnect the network.
echo.
choice /c YN /n /m "Continue? [Y/N]: "
if errorlevel 2 goto NETWORK_MENU

echo.
echo [1/5] Resetting Winsock...
netsh winsock reset
echo.
echo [2/5] Resetting TCP/IP...
netsh int ip reset
echo.
echo [3/5] Releasing IP address...
ipconfig /release
echo.
echo [4/5] Renewing IP address...
ipconfig /renew
echo.
echo [5/5] Flushing DNS cache...
ipconfig /flushdns
echo.
echo All network repair commands have been executed.
echo Restart Windows if requested or if network problems remain.
pause
goto NETWORK_MENU

:WINDOWS_MENU
cls
echo ============================================================
echo               WINDOWS REPAIR TOOLKIT
echo ============================================================
echo.
echo   [1] DISM - Quick component store health check
echo   [2] DISM - Thorough component store scan
echo   [3] DISM - Repair Windows component store
echo   [4] SFC - Scan and repair system files
echo   [5] Recommended repair sequence (DISM + SFC)
echo   [6] Back to main menu
echo.
echo DISM RestoreHealth may require an internet connection and can take
echo some time. Do not close the window while a repair is running.
echo.
choice /c 123456 /n /m "Select an option [1-6]: "
if errorlevel 6 goto MAIN
if errorlevel 5 goto WIN_SEQUENCE
if errorlevel 4 goto WIN_SFC
if errorlevel 3 goto WIN_RESTORE
if errorlevel 2 goto WIN_SCAN
if errorlevel 1 goto WIN_CHECK

goto WINDOWS_MENU

:WIN_CHECK
cls
echo Checking Windows component store health...
echo Command: DISM /Online /Cleanup-Image /CheckHealth
echo.
DISM /Online /Cleanup-Image /CheckHealth
echo.
echo DISM CheckHealth finished.
pause
goto WINDOWS_MENU

:WIN_SCAN
cls
echo Scanning the Windows component store for corruption...
echo Command: DISM /Online /Cleanup-Image /ScanHealth
echo.
DISM /Online /Cleanup-Image /ScanHealth
echo.
echo DISM ScanHealth finished.
pause
goto WINDOWS_MENU

:WIN_RESTORE
cls
echo Attempting to repair the Windows component store...
echo Command: DISM /Online /Cleanup-Image /RestoreHealth
echo.
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo DISM RestoreHealth finished. Review the output above for errors.
pause
goto WINDOWS_MENU

:WIN_SFC
cls
echo Scanning and repairing protected Windows system files...
echo Command: sfc /scannow
echo.
sfc /scannow
echo.
echo SFC scan finished. Review the result above.
pause
goto WINDOWS_MENU

:WIN_SEQUENCE
cls
echo ============================================================
echo              RECOMMENDED WINDOWS REPAIR SEQUENCE
echo ============================================================
echo.
echo This runs DISM RestoreHealth first, followed by SFC /scannow.
echo The process can take a while. Do not close this window.
echo.
choice /c YN /n /m "Start the repair sequence? [Y/N]: "
if errorlevel 2 goto WINDOWS_MENU

echo.
echo [1/2] Repairing the Windows component store...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [2/2] Scanning and repairing system files...
sfc /scannow
echo.
echo Repair sequence finished. Review both command results above.
echo Restart Windows if required.
pause
goto WINDOWS_MENU

:CLEAN_MENU
cls
echo ============================================================
echo              FILE CLEANUP AND MAINTENANCE
echo ============================================================
echo.
echo   [1] Clean current user's temporary files
echo   [2] Clean Windows temporary files
echo   [3] Clean both temporary locations
echo   [4] Clear Windows Event Logs (destructive)
echo   [5] Back to main menu
echo.
echo Temporary-file cleanup skips files that are currently in use.
echo Clearing event logs removes diagnostic history that can help
echo troubleshoot Windows problems. Use that option only when needed.
echo.
choice /c 12345 /n /m "Select an option [1-5]: "
if errorlevel 5 goto MAIN
if errorlevel 4 goto CLEAR_EVENT_LOGS
if errorlevel 3 goto CLEAN_BOTH
if errorlevel 2 goto CLEAN_WINDOWS_TEMP
if errorlevel 1 goto CLEAN_USER_TEMP

goto CLEAN_MENU

:CLEAN_USER_TEMP
cls
echo Cleaning temporary files for the current user...
echo Location: %TEMP%
echo.
call :CLEAN_DIRECTORY "%TEMP%"
echo.
echo User temporary-file cleanup finished. Files in use may have been skipped.
pause
goto CLEAN_MENU

:CLEAN_WINDOWS_TEMP
cls
echo Cleaning Windows temporary files...
echo Location: %SystemRoot%\Temp
echo.
call :CLEAN_DIRECTORY "%SystemRoot%\Temp"
echo.
echo Windows temporary-file cleanup finished. Files in use may have been skipped.
pause
goto CLEAN_MENU

:CLEAN_BOTH
cls
echo Cleaning both temporary-file locations...
echo.
echo [1/2] Current user temporary files: %TEMP%
call :CLEAN_DIRECTORY "%TEMP%"
echo.
echo [2/2] Windows temporary files: %SystemRoot%\Temp
call :CLEAN_DIRECTORY "%SystemRoot%\Temp"
echo.
echo Temporary-file cleanup finished. Files in use may have been skipped.
pause
goto CLEAN_MENU

:CLEAN_DIRECTORY
if not exist "%~1\" (
    echo Directory not found. Skipping: %~1
    exit /b 0
)
rem Remove files and subdirectories only inside the specified TEMP folder.
del /a /f /s /q "%~1\*" >nul 2>&1
for /d %%D in ("%~1\*") do (
    if exist "%%~fD\" rd /s /q "%%~fD" >nul 2>&1
)
exit /b 0

:CLEAR_EVENT_LOGS
cls
echo ============================================================
echo                    CLEAR WINDOWS EVENT LOGS
echo ============================================================
echo.
echo WARNING: This clears Windows event logs, removing diagnostic
echo records that may be needed to investigate crashes or errors.
echo This action cannot be undone by this toolkit.
echo.
choice /c YN /n /m "Are you sure you want to clear ALL accessible event logs? [Y/N]: "
if errorlevel 2 goto CLEAN_MENU

echo.
for /f "delims=" %%G in ('wevtutil.exe el') do call :CLEAR_ONE_LOG "%%G"
echo.
echo Event log clearing pass finished. Some protected logs may not clear.
pause
goto CLEAN_MENU

:CLEAR_ONE_LOG
echo Clearing: %~1
wevtutil.exe cl "%~1" >nul 2>&1
if errorlevel 1 (
    echo   Skipped or failed: %~1
) else (
    echo   Cleared: %~1
)
exit /b 0

:EXIT
endlocal
exit /b 0
