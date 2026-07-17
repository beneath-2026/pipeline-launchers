@echo off
rem Runs the dcp-tools DCP builder (https://github.com/beneath-2026/dcp-tools)
rem ─── EDIT: where dcp-tools is checked out ───────────────────────────────
set "DCP_TOOLS=X:\path\to\dcp-tools"
rem ────────────────────────────────────────────────────────────────────────

echo start dcp
py "%DCP_TOOLS%\main.py"

echo.
echo Python exit code: %ERRORLEVEL%
echo.
pause
