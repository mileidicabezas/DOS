:: Batch file to demonstrate redirection
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: Demo10.bat
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/j/

@echo off
cls
title Backup with logging
echo *******************************************
echo This batch file will do stuff
echo This is for demonstration purposes only.
echo *******************************************

:: Create a blank file or erase it if it already exists

echo *** Demo10 Logfile *** > Simple1Backup.log

SET ospath=C:\Windows\
SET filename1=explorer.exe
SET filename2=DoesNotExist.exe

echo 1. Copying %filename1% >> Simple1Backup.log
copy %ospath%%filename1% %TEMP% >> Simple1Backup.log 2>&1
echo 2. Copying %filename2% >> Simple1Backup.log
copy %ospath%%filename2% %TEMP% >> Simple1Backup.log 2>&1

echo. 
echo. Logs file document output as follow: 
TYPE Simple1Backup.log