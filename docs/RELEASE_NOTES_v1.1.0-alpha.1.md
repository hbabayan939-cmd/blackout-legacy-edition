# BLACKOUT: Legacy Edition v1.1.0-alpha.1 — Experimental Inventory Update

**The signal is still alive. This time, there's more to carry.**

This experimental edition builds on the original **DEAD SIGNAL** experience and introduces additional gameplay and interface work. It is an early pre-release, not a stable release.

## What's new

### Inventory system
- Added an on-screen inventory interface.
- Added a dedicated flashlight slot.
- Added three separate fuse slots.
- Added a live flashlight-charge counter.
- Added visual feedback when a fuse is collected.
- Adapted the inventory layout for smaller mobile screens.

### Core experience
- PSX-inspired first-person psychological survival horror.
- Exploration of the forest and Relay 07.
- The Listener encounter system.
- Normal and Hardcore difficulty modes.
- Three randomized environmental puzzles.
- Russian and English localization.

## Linux installation

1. Download the Linux archive attached to this GitHub Release.
2. Extract the archive.
3. Install Node.js 24 or newer.
4. Run `./START_DEAD_SIGNAL.sh` from the extracted folder.

The launcher starts the local game server. Keep the terminal open while playing.

## Android status

Android support is experimental. CI can produce debug APK artifacts for testing, but these are signed with a temporary runner key and are **not production-signed**. Do not treat a CI debug APK as a stable public Android release. A separately tested APK should be attached only after device QA.

## Known limitations

- This is an alpha build; inventory and mobile behavior may change.
- Android compatibility depends on the device, GPU and installed WebView.
- The Linux archive and Android APK must be built and tested before attaching them to the release.

## Credits and licensing

**BLACKOUT: Legacy Edition** is an experimental fork of **DEAD SIGNAL**.

Original game author: **Suren Ayvazyan**.  
Original game code and assets: **Apache License 2.0**.  
Bundled Three.js: **MIT License**.

See [LICENSE](../LICENSE) and [NOTICE](../NOTICE). Preserve the original attribution and license notices in all redistributed builds.

---

*Stay in the dark. Keep the signal alive.*
