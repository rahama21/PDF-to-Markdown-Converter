@echo off
title PDF to Markdown Converter

echo ====================================
echo       PDF TO MARKDOWN CONVERTER
echo ====================================
echo.
echo Enter or paste the full PDF file path:
echo.

set /p "PDF_PATH=PDF Path: "

if not exist "%PDF_PATH%" (
    echo.
    echo ERROR: File not found.
    pause
    exit /b
)

echo.
echo Converting...

for %%F in ("%PDF_PATH%") do markitdown "%PDF_PATH%" -o "%%~dpnF.md"
echo.
pause