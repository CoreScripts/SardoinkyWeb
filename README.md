# Sardoinky for the web

This repository builds the supplied Sardoinky LÖVE game into a single-threaded WebAssembly package with [Davidobot/love.js](https://github.com/Davidobot/love.js).

The original `sardoinky.love` was extracted from the appended ZIP payload of the fused `sardoinky.exe`. Its 185 `.lua` entries are LuaJIT 2.1 bytecode, while love.js uses standard Lua 5.1. The Actions workflow therefore decompiles the bytecode before patching and packaging the game. The original archive and extracted payload are preserved for provenance.

## What the port does

- Uses the love.js compatibility (`-c`) runtime: no pthreads, `SharedArrayBuffer`, service worker, or COOP/COEP headers.
- Adds a web bootstrap before any game module is loaded.
- Replaces the LuaSteam/FFI integration with a recursive, callable Steam stub. Achievement and persona calls therefore remain safe offline.
- Detects the web runtime explicitly and replaces unsupported window operations with no-ops.
- Changes streamed music sources to static sources for single-threaded audio compatibility.
- Uses a fixed virtual canvas with `t.identity = "sardoinky"` so LÖVE writes saves to IndexedDB.
- Generates `web_dist/` with a plain loading bar and status line, and a canvas that scales itself to fit any viewport.
- Web performance: the render target adapts to the device (about 1.5× the screen's short side, capped at 1280×720; `?res=1280x720` overrides it), the CRT composite pass is off by default (still available in the in-game settings), and the backdrop swirl shader uses two octaves instead of four.
- Deploys the generated site to GitHub Pages.

## Build locally

Requirements: Node.js 22 and Python 3.12. To decompile the supplied bytecode locally, first place the LuaJIT Decompiler v2 executable in `tools/luajit-decompiler-v2.exe`; a Windows environment is required for that executable.

```sh
python3 scripts/prepare-game.py --decompiler tools/luajit-decompiler-v2.exe
npm install --no-save love.js@11.4.1
npx love.js -c -t "Sardoinky" -m 134217728 sardoinky.love web_dist
node scripts/customize-shell.mjs
python3 -m http.server 8080 -d web_dist
```

`src/` is generated from the payload by `scripts/prepare-game.py`, which also applies every web patch and creates the final `sardoinky.love`. The source assets are not stored a second time in Git; they are reproduced deterministically from the supplied payload on each build.

## GitHub Actions

The `Deploy Sardoinky to GitHub Pages` workflow runs on pushes to `main` and on manual dispatch. It has two jobs:

1. A Windows runner extracts the payload, decompiles the 185 bytecode files, applies the web patches, uploads `src/` as an artifact, and commits the generated source back to `main` when it has changed.
2. An Ubuntu runner repackages `src/` into `sardoinky.love`, builds the compatibility web package, customizes the page, uploads the Pages artifact, and deploys it.

The generated `src/` commit skips CI to avoid a rebuild loop. The workflow uses a 128 MiB initial heap because the packaged game is about 49.6 MB; the original requested 64 MiB heap would be too small for the payload plus the runtime.

## Source archive

`Sardoinky.zip` contains the native dependencies `love.dll`, `lua51.dll`, `luasteam.dll`, `steam_api64.dll`, `SDL2.dll`, `OpenAL32.dll`, `mpg123.dll`, and Microsoft runtime DLLs. None are usable by WebAssembly and none are included in the browser build. The game itself contains no `love.thread` calls.

## License and distribution

This is a compatibility port of the supplied local game copy. Make sure you have permission to redistribute the game and its assets before making the repository or deployed site public.
