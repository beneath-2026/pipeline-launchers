@echo off
rem Environment-only setup: call this before running hython/hbatch manually.
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "PIPELINE_ROOT=X:\path\to\your\pipeline"
set "OCIO=X:\path\to\your\aces\config.ocio"
rem RenderPal farm credentials - read by the farm submitter tools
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
