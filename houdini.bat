@echo off
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "PIPELINE_ROOT=X:\path\to\your\pipeline"
set "HOUDINI_BIN=C:\Program Files\Side Effects Software\Houdini 21.0.440\bin"
set "OCIO=X:\path\to\your\aces\config.ocio"
set "RP_USER=your-renderpal-user"
set "RP_PASSWORD=your-renderpal-password"
set "RP_SERVER=your-renderpal-server:7506"
rem ────────────────────────────────────────────────────────────────────────

set "HSITE=%PIPELINE_ROOT%\houdini\hsite"
set "ZIBRAVDB_LICENSE_KEY=%HSITE%\zibravdb_license_key.txt"
set "HOUDINI_PACKAGE_DIR=%HSITE%\houdini\packages"
set "HOUDINI_PATH=%HSITE%\houdini;&"
set "HOUDINI_OTLSCAN_PATH=%PIPELINE_ROOT%\houdini\hda;&"
set "PYTHONPATH=%PIPELINE_ROOT%\houdini\scripts;%PYTHONPATH%"

"%HOUDINI_BIN%\houdinifx.exe"
