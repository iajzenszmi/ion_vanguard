# ION VANGUARD
## Sector 09 — original C++17 3D game technology demo

Pilot a hovercraft into a circular night-time combat arena and survive eight
increasingly difficult waves. Shoot at drones, evade projectiles, collect
repair/shield cells and use the boost to escape close combat.

![Rendered gameplay preview](preview.png)

The preview is a staged combat scene rendered by the actual game engine
(`--preview`); it is not an independently drawn concept image.

## Build on desktop Linux

The program needs a C++17 compiler, GNU make, and the SDL2 runtime. All game
geometry, visuals, fonts and gameplay are implemented in C++; no downloaded
assets or paid game engine are necessary. SDL2 provides windowing, inputs and
display presentation. On GNU/Linux the renderer loads SDL2 dynamically.

### Debian / Ubuntu

```bash
sudo apt update
sudo apt install g++ make libsdl2-2.0-0
make
./ion_vanguard
```

### Fedora

```bash
sudo dnf install gcc-c++ make SDL2
make
./ion_vanguard
```

You can build on a machine without SDL2 and run the headless tests, preview
renderer and renderer benchmark. A running SDL2 desktop/video environment is
needed for interactive play. No network access is needed after dependencies are
installed.

## Controls

| Input | Action |
|---|---|
| Enter | Deploy / restart |
| WASD or arrow keys | Move |
| Mouse | Aim at the arena surface |
| Hold left mouse button or Space | Fire |
| Hold F | Aim at nearest hostile and fire (keyboard-only assist) |
| Hold Shift | Boost while moving |
| Escape | Pause / resume; quit from title or end screen |
| Q | Quit when not playing |

Destroy every enemy to progress to the next wave. Your shield regenerates
after a brief period without damage. Green and cyan pickups restore hull or
shield respectively. Survive eight waves to secure the sector.

## Technical features

- Self-contained C++17 CPU 3D rendering pipeline.
- Perspective camera and near-plane polygon clipping.
- Triangle rasterization with reciprocal-depth Z-buffer, directional lighting,
  distance fog, procedural meshes, emissive surfaces and additive glow.
- Software-rendered HUD, tactical radar and bitmap type.
- 120 Hz fixed-step game simulation, movement smoothing, collision detection,
  projectile segment tests, resource management and three enemy behaviors.
- Particle effects and a bounded arena with obstacles.
- Pause, restart, defeat and victory states.
- SDL2 display presentation with accelerated/VSync and software fallbacks.
- Portable source-only project for desktop GNU/Linux; no compiled binary is included.

## Verification

```bash
make test                  # Headless renderer and gameplay assertions
make smoke                 # SDL dummy video driver presentation smoke test
make preview               # Write a PPM image using the game renderer
./ion_vanguard --benchmark # Render 90 frames without display/VSync
```

Tested with GNU g++ 14.2.0 (C++17, -O3, -Wall, -Wextra, -Wpedantic).
The source compiled without warnings. Headless test and 12-frame SDL dummy
video presentation test passed. The staged preview rendered 3,174 triangles.
One renderer-only benchmark averaged 89.9 FPS (11.1 ms/frame) at 960x540;
this is specific to the test hardware and is not an interactive frame-rate
guarantee.

## Scope and limitations

This is an original playable technology prototype, not a commercial AAA
engine. It is single-player with procedurally generated low-poly visuals;
it does not have sound, online multiplayer, advanced GPU shaders, textures,
save-game persistence, controllers, or large-world streaming.
The project uses Linux dynamic loading; Windows/macOS and native Android /
Termux are not verified and require adaptation. The SDL smoke test used a
dummy video driver, not a physical desktop. Full manual play-through and
testing on varied hardware remain outstanding.
