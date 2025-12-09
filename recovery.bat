@echo off
title SIMULASI DATA RECOVERY - BACKUP DATA
color 0C

set BASE=%USERPROFILE%\Desktop
set SOURCE=%BASE%\SimulasiDrive_D
set DEST=%BASE%\SimulasiDrive_C\DataRecovery_%date:~-4%%date:~4,2%%date:~7,2%_%time:~0,2%%time:~3,2%
set LOG=%DEST%\recovery_log.txt

mkdir "%DEST%"

echo =============================================================== > "%LOG%"
echo RECOVERY LOG - %date% %time% >> "%LOG%"
echo Source Folder: %SOURCE% >> "%LOG%"
echo Destination Folder: %DEST% >> "%LOG%"
echo =============================================================== >> "%LOG%"
echo. >> "%LOG%"

echo PROSES BACKUP BERLANGSUNG...
REM Hitung total file PDF dan DOCX
for /f %%A in ('dir "%SOURCE%\*.pdf" /s /b ^| find /c /v ""') do set total_pdf=%%A
for /f %%A in ('dir "%SOURCE%\*.docx" /s /b ^| find /c /v ""') do set total_docx=%%A
set /a total=%total_pdf% + %total_docx%

set counter=0

REM COPY PDF
for /r "%SOURCE%" %%F in (*.pdf) do (
    copy "%%F" "%DEST%" >nul
    set /a counter+=1
    cls
    echo Menyalin file (%counter% / %total%)
)

REM COPY DOCX
for /r "%SOURCE%" %%F in (*.docx) do (
    copy "%%F" "%DEST%" >nul
    set /a counter+=1
    cls
    echo Menyalin file (%counter% / %total%)
)

echo. >> "%LOG%"
echo =============================================================== >> "%LOG%"
echo STATUS BACKUP >> "%LOG%"
dir "%DEST%" /s >> "%LOG%"
echo =============================================================== >> "%LOG%"

echo BACKUP SELESAI!
echo Log tersimpan di: recovery_log.txt
pause
