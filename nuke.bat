@echo off
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "PIPELINE_ROOT=X:\path\to\your\pipeline"
set "NUKE_EXE=C:\Program Files\Nuke16.0v6\Nuke16.0.exe"
set "OCIO=X:\path\to\your\aces\config.ocio"
rem RenderPal farm credentials - read by the Nuke submitter plugins (commons repo)
set "RP_USER=your-renderpal-user"
set "RP_PASSWORD=your-renderpal-password"
set "RP_SERVER=your-renderpal-server:7506"
rem ────────────────────────────────────────────────────────────────────────

set "NUKE_PATH=%PIPELINE_ROOT%\nuke;%NUKE_PATH%"

"%NUKE_EXE%" --nukex
