# Verse Objective Kit

A proposed reusable objective state tracker for UEFN projects. Register an objective ID, activate it, then mark it complete. The tracker keeps state in memory for the lifetime of its instance.

## Files

- `src/objective_tracker.verse` contains the tracker and status types.

## Integration

Copy the source into your UEFN project's Verse source directory. Instantiate `objective_tracker{}` in your device, then call `Register`, `Activate`, and `Complete` with the same string ID. Each operation returns a logic value indicating success. `GetStatus` returns an optional status.

Duplicate IDs and invalid transitions return false. State is not persisted across sessions.

## Validation

This source has not been compiled or playtested in UEFN. Compile it in your project and verify registration, duplicate registration, activation, completion and unknown IDs before using it in a published island.

## Maintenance

Use GitHub Issues to report reproducible problems. Include your UEFN version and a minimal example. Contributions should include a description of the intended behavior and test results.

## Provenance

Created as a new draft for this workspace. No code or assets from the supplied archives are included. No adoption or maintenance history has been established.
