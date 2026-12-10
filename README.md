# Neon Runner Shooter — Godot 4

3D first-person runner/shooter prototype built with Godot 4 and GDScript.

## Features

- First-person `CharacterBody3D` movement with `move_and_slide()`.
- WASD steering, mouse look, jump, toggleable auto-run.
- Hitscan pistol using `RayCast3D`, infinite ammo and muzzle flash.
- Enemies in group `enemies`, direct chase, contact damage and health.
- Endless solo mode with procedural enemy spawning, despawning, difficulty scaling, distance/kills/score.
- 3-level campaign with progression saved to `user://campaign_save.json`.
- Final boss spawn in each campaign level.
- Main menu with Solo / Campaign / Continue / Exit.
- Windows export preset at `build/windows/Game.exe`.
- GitHub Actions CI build on pushes to `main`.

## Open and run

1. Install Godot 4.3 or newer.
2. Import this folder.
3. Press F6/F5 to run.
4. Mouse is captured during gameplay. Press Esc to pause/unpause.

## Windows CI

Push to `main`. GitHub Actions runs:

`godot --headless --path . --export-release "Windows Desktop" build/windows/Game.exe`

The resulting `Game.exe` is uploaded as the `game-windows` artifact.

## Notes

The visuals intentionally use primitive meshes and standard materials so the project has no external model dependencies. Music is not bundled because no copyrighted audio asset is included; add an `.ogg` file under `audio/` and an `AudioStreamPlayer` with `autoplay=true` and `loop=true` if desired.

## Generated visual textures

The `textures/` folder contains generated JPG game textures: environment panels, metal, hazard stripes, neon panels, enemy art, pistol art, muzzle/impact effects, HUD elements, buttons, dialogue panels and hologram materials.
