# Save format

Format version 1 is the output of `City.toJSON()`: name; full deterministic terrain/cell state; seed and size; treasury and sandbox flag; tick and speed; taxes; derived statistics; and representative vehicles. `City.load()` rejects unknown versions. Saves occupy browser Local Storage keys `lanternBaySave` and `lanternAuto0..2`. Exporting a key through browser tools provides a human-readable backup.
