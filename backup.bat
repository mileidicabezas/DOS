:: Batch file to demonstrate how to copy files from one directory to another 
:: By: Mileidi Cabezas
:: Initial file: 25OCT26
:: Filename: backup.bat

@echo off
cls
title File to create backups

:: Set URL for source directory.
SET filepath=C:\Users\
SET dirname=DATASS

echo *******************************************
echo This file will create a backup of the %dirname% directorty. 
echo *******************************************
echo.


:: Set URL where backups file will be created
SET backupdirpath=C:\Users\
SET backupdir=Backups

:: Define variables to ensure the correct date format.
SET folderdate=%DATE%
SET DD=%folderdate:~0,2%
SET MM=%folderdate:~3,2%
SET YY=%folderdate:~8,2%


:: Convert the number to the month’s three-letter abbreviation:
IF "%MM%"=="01" SET MMM=JAN
IF "%MM%"=="02" SET MMM=FEB
IF "%MM%"=="03" SET MMM=MAR
IF "%MM%"=="04" SET MMM=APR
IF "%MM%"=="05" SET MMM=MAY
IF "%MM%"=="06" SET MMM=JUN
IF "%MM%"=="07" SET MMM=JUL
IF "%MM%"=="08" SET MMM=AUG
IF "%MM%"=="09" SET MMM=SEP
IF "%MM%"=="10" SET MMM=OCT
IF "%MM%"=="11" SET MMM=NOV
IF "%MM%"=="12" SET MMM=DIC

:: Get date on format DDMMMYY
SET folderdateformat=%DD%%MMM%%YY%


:: Name the target directory using the ‘folderdateformat’ format. 
SET targetdir=%backupdir%\%folderdateformat%


:: Use the IF EXIST command to check whether a file exists.
IF EXIST "%dirname%\" (
    echo *******************************************
    echo Taking backup of %dirname%

    


    IF NOT EXIST "%targetdir%" (
        :: Create target directory. 
        MKDIR %targetdir%
        echo *******************************************
        echo.
        echo.

        :: Copy the files from current directory (DATA) to target directory (Backup)
        echo *******************************************
        echo Files copies listed below:
        COPY /Y "%dirname%\*" "%targetdir%\"
        echo *******************************************
        echo.
        
        echo *******************************************
        echo Backup complete! 
        echo *******************************************
        echo.
  
        
        :: Set the backup files you created to read-only.
        echo *******************************************
        echo Files secured to Read-only
        echo *******************************************
        ATTRIB +R "%targetdir%\*.*"
        echo.
        echo.
        
        :: List all files in the newly created target directory 
        echo ******************************************************************
        echo Files listed below copied to directory %targetdir%
        DIR "%targetdir%" /B /A-D
        echo ******************************************************************
        echo.
        echo. 

    ) ELSE (
        echo *******************************************
        echo Unable to take backup, file already exist! 
        echo *******************************************
        echo.
        echo.
    )

) ELSE (
    echo *******************************************
    echo The source directory %dirname% does not exist in current path.
    echo *******************************************
    echo.
    echo.
)

