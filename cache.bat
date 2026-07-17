@echo off
rem Farm cache runner: cache.bat <script.py> <scene> <startFrame> <endFrame> <ropPath>
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "PIPELINE_ROOT=X:\path\to\your\pipeline"
set "HOUDINI_BIN=C:\Program Files\Side Effects Software\Houdini 21.0.440\bin"
set "OCIO=X:\path\to\your\aces\config.ocio"
set "ZIBRAVDB_VERSION=1.3.2.0"
rem ────────────────────────────────────────────────────────────────────────

set "HSITE=%PIPELINE_ROOT%\houdini\hsite"
set "ZIBRAVDB_LICENSE_KEY=%HSITE%\zibravdb_license_key.txt"
set "HOUDINI_PACKAGE_DIR=%HSITE%\houdini\packages"
set "ZIBRAVDB_PLUGIN_PATH=%HSITE%\houdini\packages\ZibraVDB"
set "ZIBRAVDB_LIBRARY_VER_0_PATH=%HSITE%\houdini\packages\ZibraVDB_Library_0"
set "HOUDINI_PATH=%HSITE%\houdini\packages\ZibraVDB;%HSITE%\houdini\packages\ZibraVDB\windows_21.0.440_python3.11_cl.19.42;%HSITE%\houdini\packages\axiom3.3.083\houdini;%HSITE%\houdini\packages\axiom3.3.083\houdini21.0.440;%HSITE%\houdini;&"
set "HOUDINI_OTLSCAN_PATH=%PIPELINE_ROOT%\houdini\hda;&"
set "PYTHONPATH=%PIPELINE_ROOT%\houdini\scripts;%PYTHONPATH%"

echo === Running hython ===
echo Script: %1
echo Scene: %2
echo Frames: %3 - %4
echo Node: %5

"%HOUDINI_BIN%\hython.exe" %1 %2 %3 %4 %5
exit /b %ERRORLEVEL%
