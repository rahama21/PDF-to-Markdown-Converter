
@echo off
title PDF to Markdown Converter

echo ====================================
echo       PDF TO MARKDOWN CONVERTER
echo ====================================
echo.
echo Enter or paste the full PDF file path:
echo.

set /p "PDF_PATH=PDF Path: "

set "PDF_PATH=%PDF_PATH:"=%"

if not exist "%PDF_PATH%" (
    echo.
    echo ERROR: File not found.
    pause
    exit /b 1
)

echo.
echo Converting PDF...

for %%F in ("%PDF_PATH%") do (
    markitdown "%PDF_PATH%" -o "%%~dpnF.md"
)

if errorlevel 1 (
    echo.
    echo Conversion failed.
) else (
    echo.
    echo SUCCESS! Markdown file created.
)

echo.
pause
