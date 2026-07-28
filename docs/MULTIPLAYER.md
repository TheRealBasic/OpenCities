# Multiplayer protocol

Protocol 1 uses reliable WebSockets. `host`, `join`, `command`, `state`, and `reject` messages are JSON. The host validates unique command IDs, bounds, water, occupancy, known type and treasury. Accepted actions produce a full canonical snapshot; this intentionally favors correctness for small maps. Checksums are FNV-1a hashes of serialized state. The relay supports exactly one host city and closes guests if that host leaves.
