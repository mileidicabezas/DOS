:: Batch file to demonstrate conditional branching 
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: Demo7.bat
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/g/


@echo off
cls
title Find a File
echo *******************************************
echo This batch file will do stuff
echo This is for demonstration purposes only.
echo *******************************************

SET ospath=C:\Windows\WinSxS\wow64_microsoft-windows-gpowershell-exe_31bf3856ad364e35_10.0.26100.8875_none_de8306ed86372aee\
::"C:\Windows\WinSxS\wow64_microsoft-windows-gpowershell-exe_31bf3856ad364e35_10.0.26100.8875_none_de8306ed86372aee\powershell_ise.exe.config"
SET filename=powershell_ise.exe.config
::explorer.exe 

If exist %ospath%%filename% echo %filename% exists
