# DEAD SIGNAL v1.0.0 — NO SECOND CHANCES

![DEAD SIGNAL title screen](https://raw.githubusercontent.com/count-rzy/blackout/main/docs/dead-signal.jpg)

**Five flashes. Eight encounters. One life.**

The first public release of **DEAD SIGNAL**, a short PSX-style survival horror game set in a remote forest radio station. Restore Relay 07, solve three field puzzles, survive the Listener and transmit one final signal at **87.6 MHz**.

### ▶ Play instantly in your browser

**https://count-rzy.github.io/blackout/**

No downloads, account or Node.js installation required. Designed for desktop browsers with WebGL, sound, mouse and keyboard.

### ⬇ Download for Linux (offline)

**Asset: `DEAD-SIGNAL-Linux.tar.gz`**

1. Download and extract the archive.
2. Install [Node.js 24](https://nodejs.org/en/download) or newer if needed.
3. Run `./START_DEAD_SIGNAL.sh` from the extracted game folder.
4. Leave the terminal open while playing.

The archive contains the playable game and local shell launcher — not an installer. The bundled game and 3D library can run offline after extraction.

### What's included

- **Normal & Hardcore:** Hardcore has much faster frontal attacks, no directional on-screen warnings and exactly three seconds to aim at the Listener behind you.
- **Five defensive flashes:** miss once and your chances of surviving the run are gone.
- **Eight encounters:** five frontal charges, three rear apparitions, plus an acoustic radio-desk stealth sequence.
- **Procedural field puzzles:** archive timestamp, pump procedure and electrical routing are generated for each run, together with matching Russian/English clues.
- **Atmospheric PSX-inspired 3D:** forest, station, radio tower, fog, distant silhouettes, sound design, and a cinematic ending.
- **Russian and English**, fullscreen and a local Linux launcher.

### RU · Первый публичный релиз

**DEAD SIGNAL теперь можно играть бесплатно прямо в браузере:** https://count-rzy.github.io/blackout/

Пять вспышек, восемь встреч со Слушателем и одна жизнь. В игре два режима сложности, три головоломки со случайными решениями, русская локализация, полноценный звук и атмосфера PSX-хоррора.

Для запуска без интернета скачай **`DEAD-SIGNAL-Linux.tar.gz`**, распакуй архив и запусти `./START_DEAD_SIGNAL.sh` в терминале из папки игры. Для локального запуска необходим **Node.js 24** или новее. В браузерной версии ничего устанавливать не нужно.

### Technical & licensing notes

- Three.js is bundled for offline play; the game does not request microphone access.
- Automated Node.js and browser journey checks cover the game and local server.
- The game's original source code and assets are under **Apache-2.0** (© 2026 Suren Ayvazyan); bundled **Three.js** retains its separate **MIT License**.
- The published game requires a desktop browser with working WebGL. Real-world playtime and audio perception vary by system.

Report bugs through [GitHub Issues](https://github.com/count-rzy/blackout/issues).
