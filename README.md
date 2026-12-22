# Reset Admin

A Verse device for **Fortnite roleplay (RP) maps**, built with UEFN, that resets low-score players of a given class with a single trigger.

## What it does

When the trigger is activated, every member of the target class whose score is **below the minimum** is:

1. Switched to a new class
2. Teleported after a 0.5 second delay
3. Tagged with a player marker for a limited time

A HUD message is shown if at least one player is affected.

If a player is reset again while still marked, the marker timer restarts, so an older timer never removes a newer marker.

## Installation

1. Add `reset_admin.verse` to your UEFN project.
2. Build the Verse code (**Verse > Build Verse Code**).
3. Drag the `reset_admin` device into your level.
4. Assign the devices and values in the **Details** panel.

## Configuration

| Property | Type | Description |
|---|---|---|
| `ResetTrigger` | Trigger | Starts the reset |
| `TargetClass` | Class Designer | Class whose members are checked |
| `ScoreManager` | Score Manager | Used to read each player's score |
| `ClassSelector` | Class and Team Selector | Set it to the new class |
| `Teleporter` | Teleporter | Destination for reset players |
| `HudMessage` | HUD Message | Message shown when a reset happens |
| `PlayerMarker` | Player Marker | Marker attached to reset players |
| `MinimumScore` | int | Players below this score are reset (default: `25`) |
| `MarkerDuration` | float | Marker lifetime in seconds (default: `30.0`) |

## Requirements

- Unreal Editor for Fortnite (UEFN)
