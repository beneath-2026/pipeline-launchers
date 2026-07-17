# pipeline-launchers

The batch launchers that started every application in the *beneath* student film pipeline
with the right environment: OCIO/ACES colour management, the Houdini site setup (hsite,
packages, HDA scan path), Python paths, and render-farm credentials — so every artist
machine behaved identically without any local installs beyond the DCCs themselves.

## The launchers

| Launcher | Starts | Notes |
|---|---|---|
| `houdini.bat` | Houdini FX | Full env: hsite, packages, HDA path, OCIO, RenderPal credentials for the farm submitter. |
| `nuke.bat` | NukeX | OCIO + `NUKE_PATH` pointing at the pipeline's nuke tools. |
| `husk.bat` | Karma (XPU) | Headless USD render: `husk.bat <file.usd>`. |
| `cache.bat` | hython | Farm cache runner: `cache.bat <script.py> <scene> <start> <end> <ropPath>` — full plugin env (ZibraVDB, Axiom). |
| `sim.bat` | hython | Minimal hython runner: `sim.bat <script.py>`. |
| `hythonSetup.bat` | (nothing) | Environment only — call it, then run hython/hbatch yourself. |
| `dcp.bat` | dcp-tools | Runs the [DCP builder](https://github.com/beneath-2026/dcp-tools). |
| `renderPalFix.bat` | renderPal-tools | Arms the [hang-check](https://github.com/beneath-2026/renderPal-tools). |
| `substance.bat` | Substance 3D Painter | Clears `OCIO` first (Substance manages its own colour). |

## Setup

There is no config file — **each `.bat` has an `EDIT` block at the top** with placeholder
values you fill in for your machine/studio:

- `PIPELINE_ROOT` — root of your pipeline share (the folder holding `houdini/`, `nuke/`, …).
- `HOUDINI_BIN` / `NUKE_EXE` — your DCC install paths (update versions as needed).
- `OCIO` — path to your ACES `.ocio` config.
- `RP_USER` / `RP_PASSWORD` / `RP_SERVER` — RenderPal farm credentials, set in
  `houdini.bat`, `nuke.bat` and `hythonSetup.bat`. The farm submitters read them from the
  environment: the HDA in [houdini-tools](https://github.com/beneath-2026/houdini-tools)
  and the Blender/Nuke plugins in [commons](https://github.com/beneath-2026/tikCommons).
  **Never commit real credentials.**

The Houdini launchers reference the `hsite/` third-party setup (ZibraVDB, Axiom) described
in the [houdini-tools README](https://github.com/beneath-2026/houdini-tools) — remove those
lines if you don't use these plugins.
