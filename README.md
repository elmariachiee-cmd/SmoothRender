# SmoothRender 1.2 — RootHide source

Target: iPhone 7 (arm64), iOS 15.8.8, Dopamine 3 RootHide.

## Frame-pacing change
- Caps `CADisplayLink setPreferredFramesPerSecond:` requests above 60.
- Leaves 30 FPS and system-default requests unchanged.
- Does not force 60 FPS, create artificial frame delays, or add a second
  display link. Artificial pacing can itself create judder and extra load.
- Does not modify private CoreAnimation internals, resolution, or clocks.

## Important: micro-stutter limitation
This is a conservative frame-rate guard, not a guaranteed micro-stutter
remover. On a 60 Hz iPhone 7, a frame generally needs to be ready about every
16.67 ms to sustain 60 FPS. Missed deadlines caused by game-engine scheduling,
CPU/GPU saturation, thermal throttling, memory pressure, or background work
cannot be repaired by this hook. Some apps do not use CADisplayLink.

## Build
Use a RootHide-compatible Theos environment:
    make package

This archive contains source, not a prebuilt `.deb`. The wildcard process
filter in `SmoothRender.plist` injects broadly; test cautiously. If SpringBoard
or apps crash, uninstall the tweak in Safe Mode/package manager and narrow
the filter to only the processes you have tested.
