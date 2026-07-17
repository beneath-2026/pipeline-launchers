@echo off
rem Arms the RenderPal hang-check (https://github.com/beneath-2026/renderPal-tools)
rem ─── EDIT: where renderPal-tools is checked out ─────────────────────────
set "RENDERPAL_TOOLS=X:\path\to\renderPal-tools"
rem ────────────────────────────────────────────────────────────────────────

py "%RENDERPAL_TOOLS%\rp_hangcheck.py" --arm
