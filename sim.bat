@echo off
rem Run a hython script: sim.bat <script.py>
rem ─── EDIT: fill in these values for your setup ──────────────────────────
set "HOUDINI_BIN=C:\Program Files\Side Effects Software\Houdini 21.0.440\bin"
set "OCIO=X:\path\to\your\aces\config.ocio"
rem ────────────────────────────────────────────────────────────────────────

"%HOUDINI_BIN%\hython.exe" %1
