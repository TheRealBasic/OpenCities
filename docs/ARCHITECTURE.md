# Architecture

`src/simulation.js` owns seeded map generation, stable tick state, commands, economy, utilities, growth, pathfinding, serialization and checksums. `src/main.js` is presentation/input, procedurally builds meshes, and sends commands. `server.js` retains one host snapshot and relays reliable WebSocket messages. Rendering is disposable and rebuilt from authoritative cells; simulation objects never depend on scene nodes.

Ticks use controlled integer state and an explicit linear-congruential generator. Commands carry unique sequence IDs. Host snapshots are resynchronization points. The grid graph uses bounded breadth-first search and representative vehicles, avoiding per-citizen agents.
