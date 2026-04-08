@echo off
setlocal

if "%~1"=="" (
    echo Usage: %~nx0 ^<tex-file^> [output-dir]
    echo Example: %~nx0 beamer\beamer-quickstart.tex out
    exit /b 1
)

set "SCRIPT_DIR=%~dp0"
pushd "%SCRIPT_DIR%" >nul

set "TEXFILE=%~1"
set "OUTDIR=%~2"
if "%OUTDIR%"=="" set "OUTDIR=out"

latexmk -cd -pdfxe -file-line-error -halt-on-error -interaction=nonstopmode -outdir="%OUTDIR%" "%TEXFILE%"
set "EXITCODE=%ERRORLEVEL%"

if not "%EXITCODE%"=="0" (
    popd >nul
    exit /b %EXITCODE%
)

echo.
echo Build finished: %TEXFILE%
echo Output directory: %OUTDIR%
popd >nul
