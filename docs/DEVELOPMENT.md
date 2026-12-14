# Development & QA — DEAD SIGNAL

This document contains the engineering and verification instructions moved from the player-facing README for the public v1.0.0 release.

## Project structure

| Path | Responsibility |
| --- | --- |
| `index.html`, `style.css` | Game canvas, menus, prompts and HUD |
| `src/main.js` | Render loop, input, objectives and pause state |
| `src/equipment.js`, `src/generator.js`, `src/puzzles.js` | Interactive machinery, puzzle state and receiver logic |
| `src/reader.js`, `src/listener.js` | Notes and instrument displays, timed encounter |
| `src/difficulty.js`, `src/director.js` | Attack milestones, line of sight, charge budget and responses |
| `src/menu.js`, `src/display.js`, `src/locale.js` | Capture, fullscreen, preferences and RU/EN text including 3D signs |
| `src/events.js` | Scripted scares, light and sound progression, final camera sequence |
| `src/player.js` | Movement, collision and interaction sight lines |
| `src/geometry.js` | Shared building blocks, instancing, lights and signs |
| `src/forest.js` | Seeded forest, paths and terrain details |
| `src/site.js`, `src/depots.js` | Station, tower, outbuildings and pickups |
| `src/art.js`, `src/audio.js` | Procedural artwork, sky, effects and Web Audio cues |
| `vendor/` | Three.js 0.160.1 ES module and its [MIT license](vendor/LICENSE) |

## Verification

Use Node.js 24 and npm. The game has no runtime dependencies to install. The test suite uses the locked Playwright Core dev dependency. Install a desktop Google Chrome in its standard location for the default headless tests.

Create the standalone Linux release archive with `./scripts/package-linux.sh`. It writes `dist/DEAD-SIGNAL-Linux.tar.gz` by default; pass a different output path as the first argument. The archive includes the game, launcher, bundled Three.js, and license notices. Players need Node.js 24 or newer to run the local server.

```sh
npm ci --ignore-scripts --no-audit --no-fund
npm test
npm run smoke
npm run journey
node tests/pump.mjsPlaywri
node tests/performance.mjs
```

- `npm test` checks difficulty, movement, 2,000 seeds, localization, server readiness, conflicts and shutdown. Keep 5173 free or serving this checkout. Run `./START_DEAD_SIGNAL.sh` to check the Linux launcher and default browser integration. GitHub Actions also checks module syntax and runs the journey in Chrome on Ubuntu for pushes to the feature branch and PRs to main.
- Smoke exercises both difficulties, the audio gate, language persistence, fullscreen and refusal, pause/focus loss, sound, both deaths and restart. Journey includes smoke, then plays through both difficulties with deterministic puzzle seeds on the Russian route with keyboard and relative mouse events, checks a live language switch, eight distinct attacks, zero charges, the console, transmission and replay. Expect PASS messages and exit code 0.
- The driver injects a fixed encounter random source and steps the real game loop in 50 ms increments, rendering selected frames. Tests never set progress. All browser sessions are isolated and headless. Native pointer capture is stubbed before load to protect the desktop cursor. These tests cover lock events and drag fallback, not OS integration, human reaction time or perceived audio quality. Native fullscreen availability is printed separately. No test controls are served by `npm start`.
- Pump compares red pixel counts at fixed poses (below 6,500 at 1280×720). For reference run `node tests/pump.mjs --before` with Git and commit `086fb61` available. It serves the historical modules in memory and hides individual lights in control frames. Screenshots stay under ignored `.qa/`.
- The performance check keeps normal animation frames at 1280×720 and prints the GPU, FPS and P95 frame interval in ms over a ten-second approach with one flash. Run on a quiet desktop. Results depend on GPU acceleration, screen refresh rate and load.

Firefox needs WebGL support in headless mode. Browser CI runs Chrome only. For Chromium without system Chrome, install the matching browser with `npx --no-install playwright-core install chromium` and set `BROWSER=chromium`.

For current player instructions, online play, and download links, see [README](../README.md).
