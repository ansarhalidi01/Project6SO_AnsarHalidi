@echo off
title SIMULASI DATA RECOVERY - SETUP ENVIRONMENT


echo =====================================================================
echo Mempersiapkan Struktur Data Simulasi...
echo =====================================================================

set BASE=%USERPROFILE%\Desktop

:: Membuat drive simulasi
mkdir "%BASE%\SimulasiDrive_D"
mkdir "%BASE%\SimulasiDrive_C"

echo Membuat folder dan file...
for /L %%A in (1,1,10) do (
    mkdir "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A"
    mkdir "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_B"
    mkdir "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_C"

    echo File A > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A\dokumen_%%A_A.pdf"
    echo Data A > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A\data_%%A_A.csv"
    echo Catatan A > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A\catatan_%%A_A.txt"
    echo Laporan A > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A\laporan_%%A_A.docx"
    echo Script > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_A\aplikasi_%%A_A.bat"

    echo B file > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_B\fileB_%%A.log"

    echo C file > "%BASE%\SimulasiDrive_D\Folder_%%A\SubFolder_C\fileC_%%A.py"
)

echo =====================================================================
echo SETUP SELESAI!
echo Folder sumber: SimulasiDrive_D
echo Folder tujuan: SimulasiDrive_C
echo =====================================================================
pause
