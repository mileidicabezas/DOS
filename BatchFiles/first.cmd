:: Batch file to download student assignments 
:: By: Mileidi Cabezas
:: Initial file: 24OCT26
:: Filename: first.cmd
:: Based on original files by JOR: https://jor-donegal.github.io/BatchFiles26/1.%20Batch%20Files/z/

@echo off

SETLOCAL enabledelyedexpansion

set "inputFile=../LNumbers.txt"

if not exist "%inputFile%" (
    echo File not found: %inputFile%
    exit /B
)

for /f "token=* delims=" %%A in (%inputFile%) do (
    git clone https://github.com/"%%A"/first
    ren first %%A
    echo %%A
)

ENDLOCAL
