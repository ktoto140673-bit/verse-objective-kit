# Verse Objective Kit

A draft in-memory objective state tracker for UEFN Verse projects.

## Usage

Copy src/objective_tracker.verse into your Verse project. Instantiate objective_tracker{} in a device. Call Register with an objective ID, then Activate and Complete with the same ID. Each returns a logic value indicating success. GetStatus returns an optional status.

Duplicate IDs and invalid transitions return false. State lasts for the lifetime of the tracker instance and is not persisted.

## Validation

This draft has not been compiled or playtested in UEFN. Before use, compile it and check duplicate registration, valid transitions, invalid transitions and unknown IDs.

## Contributing

Report issues with your UEFN version and a minimal example. Include test results with proposed changes.

## Provenance

New draft created with AI assistance. No supplied game assets or third-party archives are included. Adoption and maintenance history have not been established.
