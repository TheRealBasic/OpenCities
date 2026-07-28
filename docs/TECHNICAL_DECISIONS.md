# Technical decisions

## Browser WebGL, JavaScript modules, and a local relay

Godot was preferred, but no Godot binary or export templates are available in the build environment. Three.js plus Vite produces a self-contained static WebGL client that can be tested here and runs on Windows without paid tooling. A thin Node `ws` relay supplies direct-IP/LAN two-player networking. It requires no permanent backend: either player can run it.

The authoritative `City` model has no rendering dependencies. JSON commands and snapshots create a clean seam for a future Godot renderer or desktop wrapper. The host alone advances canonical simulation and approves commands. Local Storage was selected for atomic browser-profile persistence; save data is readable JSON.
