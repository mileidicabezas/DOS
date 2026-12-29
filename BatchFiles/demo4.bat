:: Demo batch file to demontrate variables 
:: By: Mileidi Cabezas
:: Initial file: 18OCT2026 
:: Filename: Demo3.bat 
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/d/
@echo off 
cls 
title Variable test
echo *********************************
echo This the batch file #4
echo File for demontration purposes
echo *********************************

echo *** About to do something critical ***
echo *** press [ctrl][c] to exit or any key to continue ***
pause 

SETLOCAL

SET clonepath=V:\Clone of UB1604-Server\
SET clonename=UB1604-04JAN18.vmx
echo Path to Clone is %clonepath%%clonename%

SET /A calculation=12+12/4
echo We got %calculation%

ENDLOCAL

EXIT

