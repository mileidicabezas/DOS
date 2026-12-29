:: Batch file to display success or failure 
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: Demo9.bat
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/i/
@echo off
cls
title Error level tester v.2
echo *******************************************
echo This batch file will do stuff
echo This is for demonstration purposes only.
echo *******************************************

SET ospath=C:\windows\
SET filename1=explorer.exe
SET filename2=DoesNotExist.exe




Copy %ospath%%filename1% %TEMP% && echo Copy of %filename1 worked!
echo.
echo.
Copy %ospath%%filename2% %TEMP% || echo Copy %filename1% failed!

:: Copy %ospath%%filename2% %TEMP% && echo Copy %filename1% failed!

copy %ospath%%filename2% %TEMP% || echo EXIT /B 1