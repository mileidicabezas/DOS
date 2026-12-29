:: Demo batch file to configure something 
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: Demo8.bat
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/h/
@echo off
cls
title Error level tester
echo *******************************************
echo This batch file will do stuff
echo This is for demonstration purposes only.
echo *******************************************

:: SET ospath=C:\Windows\WinSxS\wow64_microsoft-windows-gpowershell-exe_31bf3856ad364e35_10.0.26100.8875_none_de8306ed86372aee\
::"C:\Windows\WinSxS\wow64_microsoft-windows-gpowershell-exe_31bf3856ad364e35_10.0.26100.8875_none_de8306ed86372aee\powershell_ise.exe.config"
:: SET filename=powershell_ise.exe.config
::explorer.exe 

SET ospath=C:\Windows\
SET filename=DoesNotExist.exe 
::SET filename=explorer.exe

Copy %ospath%%filename% %TEMP%

IF %ERRORLEVEL% NEQ 0 (
 echo The error level was %ERRORLEVEL% and that did not work.
)