@echo off
rem Karma XPU render of a USD file: husk.bat <file.usd>
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "PIPELINE_ROOT=X:\path\to\your\pipeline"
set "HOUDINI_BIN=C:\Program Files\Side Effects Software\Houdini 21.0.440\bin"
set "OCIO=X:\path\to\your\aces\config.ocio"
rem ────────────────────────────────────────────────────────────────────────

set "HSITE=%PIPELINE_ROOT%\houdini\hsite"
set "ZIBRAVDB_LICENSE_KEY=%HSITE%\zibravdb_license_key.txt"
set "HOUDINI_PACKAGE_DIR=%HSITE%\houdini\packages"
set "HOUDINI_PATH=%HSITE%\houdini;&"
set "HOUDINI_OTLSCAN_PATH=%PIPELINE_ROOT%\houdini\hda;&"
set "PYTHONPATH=%PIPELINE_ROOT%\houdini\scripts;%PYTHONPATH%"

"%HOUDINI_BIN%\karma.exe" --ocio 1 -V 9 --engine xpu --usd-input %1
