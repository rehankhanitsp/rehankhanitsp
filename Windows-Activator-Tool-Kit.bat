@echo off
title Windows Activation Toolkit
color 0A
cls

:: Admin Check
net session >nul 2>&1
if %errorlevel% neq 0 (
 echo Please run as Administrator!
 pause
 exit
)

:menu
cls
echo ======================================
echo       Windows Activation Toolkit
echo ======================================
echo.
echo 1. Windows Trial
echo 2. Activate with Genuine Key
echo 3. Free Activation (Use at your own risk)
echo 4. Remove Previous Key
echo 5. Developer Info
echo 6. Exit
echo.
set /p choice=Enter your choice (1-6): 

if "%choice%"=="1" goto trial
if "%choice%"=="2" goto genuine
if "%choice%"=="3" goto thirdparty
if "%choice%"=="5" goto dev
if "%choice%"=="4" goto removekey
if "%choice%"=="6" exit

goto menu

:: ==============================
:trial
cls
echo Extending Windows Trial...
cscript //nologo %windir%\system32\slmgr.vbs /rearm
echo.
echo Trial extended successfully!
echo Please restart your system.
pause
goto menu

:: ==============================
:genuine
cls
echo Genuine Activation Selected
echo.
set /p KEY=Enter your Windows License Key: 
echo Installing key...
cscript //nologo %windir%\system32\slmgr.vbs /ipk %KEY%
echo Activating...
cscript //nologo %windir%\system32\slmgr.vbs /ato
echo.
echo Activation Status:
cscript //nologo %windir%\system32\slmgr.vbs /xpr
pause
goto menu

:: ==============================
:thirdparty
cls
echo Third Party Activation
echo ======================================
echo.

@echo off
title Windows 10 ALL version activator&cls&echo ************************************ &echo Supported products:&echo - Windows 10 Home&echo - Windows 10 Professional&echo - Windows 10 Enterprise, Enterprise LTSB&echo - Windows 10 Education&echo.&echo.&echo ************************************ &echo Windows 10 activation...
cscript //nologo c:\windows\system32\slmgr.vbs /ipk TX9XD-98N7V-6WMQ6-BX7FG-H8Q99 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk 3KHY7-WNT83-DGQKR-F7HPR-844BM >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk 7HNRX-D7KGG-3K4RQ-4WPJ4-YTDFH >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk PVMJN-6DFY6-9CCP6-7BKTT-D3WVR >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk W269N-WFGWX-YVC9B-4J6C9-T83GX >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk MH37W-N47XK-V7XM9-C7227-GCQG9 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk NW6C2-QMPVW-D7KKK-3GKT6-VCFB2 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk NW6C2-QMPVW-D7KKK-3GKT6-VCFB2 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk 2WH4N-8QGBV-H22JP-CT43Q-MDWWJ >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk NPPR9-FWDCX-D2C8J-H872K-2YT43 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk DPH2V-TTNVB-4X9Q3-TJR4H-KHJW4 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk WNMTR-4C88C-JK8YV-HQ7T2-76DF9 >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ipk 2F77B-TNFGY-69QQF-B8YKP-D69TJ >nul
echo ************************************ &echo.&echo.&set i=1
:server
if %i%==1 set KMS_Sev=kms.chinancce.com
if %i%==2 set KMS_Sev=NextLevel.uk.to
if %i%==3 set KMS_Sev=GuangPeng.uk.to
if %i%==4 set KMS_Sev=AlwaysSmile.uk.to
if %i%==5 set KMS_Sev=kms.chinancce.com 
if %i%==6 set KMS_Sev=kms.shuax.com
if %i%==7 exit
cscript //nologo c:\windows\system32\slmgr.vbs /skms %KMS_Sev% >nul
cscript //nologo c:\windows\system32\slmgr.vbs /ato | find /i "successfully" && (echo.&  ************************************ & echo. & choice /n /c YN /m "Do you want to restart your PC now [Y,N]?" & if errorlevel 2 exit) || (echo The connection to the server failed! Trying to connect to another one... & echo Please wait... & echo. & echo. & set /a i+=1 & goto server)
shutdown.exe /r /t 00

echo.
pause
goto menu

:: ==============================
:dev
cls
echo ======================================
echo Developer Information
echo ======================================
echo.
echo Name   : Rehan Khan
echo GitHub : https://github.com/rehankhanitsp/rehankhanitsp
echo.
pause
goto menu

:: ==============================
:removekey
cls
echo Removing Installed Product Key...
cscript //nologo %windir%\system32\slmgr.vbs /upk

echo Clearing Product Key from Registry...
cscript //nologo %windir%\system32\slmgr.vbs /cpky

echo.
echo Previous key removed successfully!
pause
goto menu