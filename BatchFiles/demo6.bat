:: Batch file to demonstrate arguments 
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: Demo6.bat
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/f/


@echo off
cls
title User prompt test
echo *******************************************
echo Welcome 
echo This batch file will do stuff
echo This is for demonstration purposes only.
echo *******************************************

set /p NAME=WHat is your name?
set /p LASTNAME=WHat is your last name?
echo Hi and Welcome %NAME%, %LASTNAME%

