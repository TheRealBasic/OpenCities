# Lantern Bay

Lantern Bay is an original, playable cooperative 3D city builder. It uses Three.js, an orthographic WebGL world, a deterministic fixed-tick simulation, browser-local saves, and a tiny host-authoritative LAN relay. Roads, three zones, automatic three-level growth, utilities, services, taxes, demand, traffic representatives, time controls, procedural terrain, trees and water form a compact complete sandbox loop.

## Prerequisites and launch

Install [Node.js 20 LTS or newer](https://nodejs.org/) on Windows, macOS, or Linux. Clone the repository, then:

```sh
npm install
npm run dev
```

Open the printed local URL (normally `http://localhost:5173`). Windows users may double-click `run-windows.bat`, which installs packages, starts the relay, and opens the development game. For a distributable static build run `npm run build`; serve `dist` with any local static server. A Windows desktop wrapper is not currently bundled.

## Play

Create a seed, then connect roads from the western outside highway. Place a Wind Array and Water Tower, paint Homes beside roads, then add Shops and Industry. Buildings develop on simulation ticks when road and utility requirements are met. Drag with the middle/left mouse to pan, right-drag to orbit, wheel to zoom, WASD/arrows to move, and Home to reset. Toolbar buttons select construction; City opens taxes and capacity details.

## Two-player hosting

1. On Ryan's machine run `npm run server` (TCP port 8787), then `npm run dev`.
2. Ryan chooses **Host Co-op**, configures a city, and generates it.
3. Assar opens another instance and chooses **Join Co-op**. For one PC use `localhost:8787`; over LAN enter Ryan's LAN address such as `192.168.1.20:8787`.
4. For direct internet IP, Ryan forwards TCP 8787 and Assar enters Ryan's public IP. There is no discovery, account, cloud, or UPnP dependency.

The host validates construction, owns money and ticks, and broadcasts canonical snapshots. Duplicate command IDs, invalid cells, occupancy and funds are checked. A client disconnect leaves the host city intact; a host disconnect returns clients to a safe disconnected state.

## Saves and settings

**Save** stores a versioned JSON snapshot in that browser profile's Local Storage and rotates three autosave-compatible copies. **Continue** loads the latest manual snapshot. Browser developer tools → Application → Local Storage exposes `lanternBaySave` and `lanternAuto0..2` for recovery; copy an autosave value to `lanternBaySave`. Host saves are authoritative in co-op. Camera/UI/debug preferences are separate keys. Enable network diagnostics in Settings.

## Tests and production build

```sh
npm test
npm run build
# or both:
./scripts/test-headless.sh
```

The tests cover seeded maps, starting access, validation and duplicate protection, graph paths, road access, utility-gated growth, economy, deterministic stepping, versioned save round trips, checksums and snapshot consistency.

## Current scope

This compact release deliberately uses aggregate households and representative traffic. Straight grid roads are reliable; avenues/one-way geometry, pipe networks, service dispatch, sound, save screenshots, LAN discovery, native Windows packaging, diagonal roads, loans, and advanced overlays are future work. See [known limitations](docs/KNOWN_LIMITATIONS.md).
