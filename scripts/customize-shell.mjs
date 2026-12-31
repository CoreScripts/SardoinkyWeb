import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

const output = path.resolve('web_dist');
const file = (name) => path.join(output, name);

// GitHub Pages caches assets aggressively and cannot send custom headers. Stamp the
// data/package/script URLs with a content hash so a cached game.js never pairs with a
// different game.data (which makes LÖVE see a truncated .love archive).
const dataHash = crypto.createHash('sha256').update(fs.readFileSync(file('game.data'))).digest('hex').slice(0, 12);
let gameJs = fs.readFileSync(file('game.js'), 'utf8');
if (gameJs.includes("var REMOTE_PACKAGE_BASE = 'game.data';")) {
  gameJs = gameJs.replace("var REMOTE_PACKAGE_BASE = 'game.data';", `var REMOTE_PACKAGE_BASE = 'game.data?v=${dataHash}';`);
}
// emscripten's preload cache (IndexedDB) keys on this uuid. It is random per build, so it
// would miss after every deploy and re-download the whole ~49 MB package; derive it from
// the package itself instead.
gameJs = gameJs.replace(/"package_uuid":"[^"]*"/, `"package_uuid":"sardoinky-${dataHash}"`);
fs.writeFileSync(file('game.js'), gameJs);
const gameJsHash = crypto.createHash('sha256').update(fs.readFileSync(file('game.js'))).digest('hex').slice(0, 12);

// love.js only pushes the save files to IndexedDB from a beforeunload handler, which
// iOS drops when the page is refreshed or closed. Export FS.syncfs so the page can
// flush saves as they happen.
let loveJs = fs.readFileSync(file('love.js'), 'utf8');
const fsExport = 'Module["FS_createDataFile"]=FS.createDataFile;';
if (loveJs.includes(fsExport) && !loveJs.includes('Module["syncfs"]')) {
  loveJs = loveJs.replace(fsExport, `${fsExport}Module["syncfs"]=function(callback){FS.syncfs(false,callback||function(){})};`);
  fs.writeFileSync(file('love.js'), loveJs);
}
const loveJsHash = crypto.createHash('sha256').update(fs.readFileSync(file('love.js'))).digest('hex').slice(0, 12);
const loveWasmHash = crypto.createHash('sha256').update(fs.readFileSync(file('love.wasm'))).digest('hex').slice(0, 12);

// index.html loads everything relative to itself. singlefile.html is a copy that can be
// saved anywhere and played on its own: it pulls the same files from a CDN instead,
// trying raw.githack.com (correct MIME types) and falling back to raw.githubusercontent.com.
const LOCAL_BASES = "['']";
const CDN_BASES = "['https://raw.githack.com/CoreScripts/SardoinkyWeb/main/docs/', 'https://raw.githubusercontent.com/CoreScripts/SardoinkyWeb/main/docs/']";

function buildHtml(assetBases) {
  return `<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no, viewport-fit=cover">
    <meta name="theme-color" content="#101820">
    <title>SARDOINKY</title>
    <style>
      :root { color-scheme: dark; }
      html, body { margin: 0; height: 100%; background: #101820; overflow: hidden; }
      body {
        position: fixed; inset: 0; display: flex; align-items: center; justify-content: center;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        -webkit-user-select: none; user-select: none; -webkit-tap-highlight-color: transparent;
        -webkit-touch-callout: none; touch-action: none;
      }
      #canvas { display: block; touch-action: none; outline: none; visibility: hidden; background: #000; }
      #canvas.ready { visibility: visible; }
      #loader {
        position: fixed; inset: 0; z-index: 2; display: flex; flex-direction: column;
        align-items: center; justify-content: center; gap: 16px; padding: 24px;
        box-sizing: border-box; background: #101820; color: #cfe0eb; transition: opacity .35s ease;
      }
      #loader.done { opacity: 0; pointer-events: none; }
      #loader-title { font-size: 19px; font-weight: 700; letter-spacing: .3em; text-indent: .3em; color: #e9f2f8; opacity: .85; }
      #loader-bar { width: min(300px, 70vw); height: 6px; border-radius: 999px; background: #223140; overflow: hidden; }
      #loader-fill { width: 0%; height: 100%; border-radius: 999px; background: linear-gradient(90deg, #3d8fb4, #8ec3e3); transition: width .18s ease-out; }
      #loader-status { min-height: 1.2em; font-size: 13px; opacity: .72; text-align: center; }
      #web-error { display: none; position: fixed; inset: 8px; z-index: 6; overflow: auto; margin: 0;
        padding: 12px; border-radius: 8px; background: #320c0c; color: #ffdede; white-space: pre-wrap;
        font: 12px/1.45 ui-monospace, Menlo, monospace; }
      #web-log { display: none; position: fixed; left: 0; top: 0; z-index: 7; max-width: 100vw;
        max-height: 45vh; overflow: auto; margin: 0; padding: 6px; background: rgba(0, 0, 0, .82);
        color: #9f9; font: 11px/1.3 ui-monospace, Menlo, monospace; white-space: pre-wrap; }
    </style>
  </head>
  <body>
    <canvas id="canvas" oncontextmenu="event.preventDefault()"></canvas>

    <div id="loader" role="status" aria-live="polite">
      <div id="loader-title">SARDOINKY</div>
      <div id="loader-bar"><div id="loader-fill"></div></div>
      <div id="loader-status">Loading…</div>
    </div>

    <pre id="web-error"></pre>
    <pre id="web-log"></pre>

    <script>
      (function () {
        'use strict';

        var canvas = document.getElementById('canvas');
        var loader = document.getElementById('loader');
        var loaderFill = document.getElementById('loader-fill');
        var loaderStatus = document.getElementById('loader-status');
        var errorBox = document.getElementById('web-error');
        var logBox = document.getElementById('web-log');
        var showLog = new URLSearchParams(location.search).has('debug');
        if (showLog) logBox.style.display = 'block';

        // Share of the progress bar spent on each download stage.
        var ENGINE_SHARE = 20;
        var DATA_SHARE = 72;
        var FIRST_FRAME_MARKER = 'first frame presented';
        var SAVE_MARKER = '[web] files changed';
        var ASSET_BASES = ${assetBases};
        var assetBase = '';
        var started = false;

        // iOS keeps every Web Audio context suspended until a user gesture, and the LÖVE
        // runtime creates its context while loading (before any tap). Remember the contexts
        // and resume them on the first press.
        var audioContexts = [];
        ['AudioContext', 'webkitAudioContext'].forEach(function (name) {
          var Original = window[name];
          if (!Original) return;
          function Tracked() {
            var context = new (Function.prototype.bind.apply(Original, [null].concat(Array.prototype.slice.call(arguments))))();
            audioContexts.push(context);
            return context;
          }
          Tracked.prototype = Original.prototype;
          window[name] = Tracked;
        });
        function unlockAudio() {
          for (var index = 0; index < audioContexts.length; index++) {
            if (audioContexts[index].state === 'suspended') audioContexts[index].resume();
          }
        }
        ['pointerdown', 'touchstart', 'mousedown', 'keydown', 'click'].forEach(function (type) {
          window.addEventListener(type, unlockAudio, true);
        });
        document.addEventListener('visibilitychange', function () {
          if (document.visibilityState === 'visible') unlockAudio();
        });
        window.__sardoinkyAudio = audioContexts;

        function setProgress(percent, text) {
          var value = Math.max(0, Math.min(100, percent));
          loaderFill.style.width = value.toFixed(1) + '%';
          if (text) loaderStatus.textContent = text;
        }

        function showError(message) {
          errorBox.style.display = 'block';
          errorBox.textContent += message + '\\n';
        }

        function append(kind, args) {
          var text;
          try {
            text = Array.prototype.map.call(args, function (a) {
              return typeof a === 'string' ? a : (a && a.stack) || JSON.stringify(a);
            }).join(' ');
          } catch (e) {
            text = String(args[0]);
          }
          if (!text) return;
          if (showLog) {
            logBox.textContent += '[' + kind + '] ' + text + '\\n';
            logBox.scrollTop = logBox.scrollHeight;
          }
          if (text.indexOf(FIRST_FRAME_MARKER) !== -1) hideLoader();
          if (text.indexOf(SAVE_MARKER) !== -1) schedulePersist();
          if (/Error:|stack traceback|Syntax error|assertion failed/i.test(text)) showError(text);
        }

        ['log', 'warn', 'error'].forEach(function (kind) {
          var original = console[kind].bind(console);
          console[kind] = function () { append(kind, arguments); original.apply(console, arguments); };
        });

        window.addEventListener('error', function (event) {
          var message = event.message || String(event.error);
          showError(message);
          if (showLog) {
            logBox.textContent += '[uncaught] ' + message + ((event.error && event.error.stack) ? ' :: ' + event.error.stack : '') + '\\n';
            logBox.scrollTop = logBox.scrollHeight;
          }
        });

        // Auto-scale: fit the canvas into the viewport at its own aspect ratio.
        function fitCanvas() {
          var cw = canvas.width, ch = canvas.height;
          if (!cw || !ch || (cw === 300 && ch === 150)) return;
          var vw = document.documentElement.clientWidth || window.innerWidth;
          var vh = document.documentElement.clientHeight || window.innerHeight;
          if (!vw || !vh) return;
          var scale = Math.min(vw / cw, vh / ch);
          canvas.style.width = Math.round(cw * scale) + 'px';
          canvas.style.height = Math.round(ch * scale) + 'px';
          if (started) canvas.classList.add('ready');
        }
        window.addEventListener('resize', fitCanvas);
        window.addEventListener('orientationchange', function () { setTimeout(fitCanvas, 150); });
        if (window.visualViewport) window.visualViewport.addEventListener('resize', fitCanvas);

        function hideLoader() {
          if (started) return;
          started = true;
          setProgress(100, 'Ready');
          fitCanvas();
          canvas.classList.add('ready');
          loader.classList.add('done');
          setTimeout(function () { loader.style.display = 'none'; }, 450);
        }

        // Saves live in the in-memory filesystem until they are pushed to IndexedDB.
        var persistTimer = 0;
        var syncBusy = false;
        var syncQueued = false;
        var saveDirty = false;

        function persist(force) {
          // love.js runs its own load-time sync before the game boots; a second sync
          // started from here while that one is in flight breaks it.
          if (!started) return;
          if (!saveDirty && !force) return;
          if (typeof Module.syncfs !== 'function') return;
          if (syncBusy) { syncQueued = true; return; }
          saveDirty = false;
          syncBusy = true;
          try {
            Module.syncfs(function (error) {
              syncBusy = false;
              if (error) {
                saveDirty = true;
                if (showLog) console.warn('save sync failed: ' + error);
              }
              if (syncQueued) { syncQueued = false; persist(false); }
            });
          } catch (error) {
            syncBusy = false;
            saveDirty = true;
            if (showLog) console.warn('save sync threw: ' + ((error && error.message) || error));
          }
        }
        function schedulePersist() {
          saveDirty = true;
          if (persistTimer) return;
          persistTimer = setTimeout(function () { persistTimer = 0; persist(false); }, 600);
        }
        window.addEventListener('pagehide', function () { persist(true); });
        window.addEventListener('beforeunload', function () { persist(true); });
        document.addEventListener('visibilitychange', function () {
          if (document.visibilityState === 'hidden') persist(true);
        });
        setInterval(function () { persist(true); }, 20000);

        // Phones get a smaller backing store: the full-screen backdrop shader and the
        // canvas blit dominate mobile GPUs, and the canvas is CSS-scaled to the screen.
        function pickResolution() {
          var override = new URLSearchParams(location.search).get('res');
          if (override && /^\\d{3,4}x\\d{3,4}$/.test(override)) return override;
          var shortSide = Math.min(screen.width || 1024, screen.height || 768);
          var width = Math.max(640, Math.min(1280, Math.round(shortSide * 1.5)));
          return width + 'x' + Math.round(width * 9 / 16);
        }

        var Module = {
          arguments: ['./game.love', '--res', pickResolution()],
          INITIAL_MEMORY: 134217728,
          canvas: canvas,
          locateFile: function (path) { return assetBase + path; },
          print: function (text) { append('out', [text]); },
          printErr: function (text) { append('err', [text]); },
          setStatus: function (text) {
            if (!text) return;
            var pair = /\\((\\d+)\\/(\\d+)\\)/.exec(text);
            if (text.indexOf('Downloading data') === 0) {
              if (pair) {
                var fraction = Number(pair[1]) / Math.max(1, Number(pair[2]));
                setProgress(ENGINE_SHARE + fraction * DATA_SHARE, 'Loading game… ' + Math.round(fraction * 100) + '%');
              } else {
                setProgress(ENGINE_SHARE, 'Loading game…');
              }
              return;
            }
            if (text.indexOf('Preparing') === 0) {
              setProgress(ENGINE_SHARE + DATA_SHARE + 4, 'Starting game…');
              return;
            }
            if (text.indexOf('Downloading') === 0) setProgress(ENGINE_SHARE * 0.5, 'Loading game…');
          },
          totalDependencies: 0,
          remainingDependencies: 0,
          monitorRunDependencies: function (left) {
            this.remainingDependencies = left;
            if (left === 0) setProgress(ENGINE_SHARE + DATA_SHARE + 4, 'Starting game…');
          }
        };
        window.Module = Module;

        function fetchWithProgress(url, onProgress) {
          return new Promise(function (resolve, reject) {
            var xhr = new XMLHttpRequest();
            xhr.open('GET', url, true);
            xhr.responseType = 'arraybuffer';
            xhr.onprogress = function (event) {
              if (event.lengthComputable && event.total) onProgress(Math.min(1, event.loaded / event.total));
            };
            xhr.onload = function () {
              if (xhr.status === 200 || xhr.status === 304 || (xhr.status === 0 && xhr.response)) {
                onProgress(1);
                resolve(xhr.response);
              } else {
                reject(new Error('HTTP ' + xhr.status + ' for ' + url));
              }
            };
            xhr.onerror = function () { reject(new Error('Network error for ' + url)); };
            xhr.send();
          });
        }

        // Scripts are fetched as text and run inline, so a source that serves JavaScript
        // with the wrong Content-Type (raw.githubusercontent.com uses text/plain) still works.
        function loadInlineScript(url) {
          return fetch(url).then(function (response) {
            if (!response.ok) throw new Error('HTTP ' + response.status + ' for ' + url);
            return response.text();
          }).then(function (source) {
            var script = document.createElement('script');
            script.textContent = source;
            document.body.appendChild(script);
          });
        }

        function pickBase() {
          if (ASSET_BASES.length < 2) return Promise.resolve(ASSET_BASES[0] || '');

          var index = 0;
          function attempt() {
            if (index >= ASSET_BASES.length) return Promise.reject(new Error('No reachable source for the game files'));
            var candidate = ASSET_BASES[index++];
            return fetch(candidate + 'game.js', { method: 'GET' }).then(function (response) {
              if (!response.ok) throw new Error('HTTP ' + response.status);
              return candidate;
            }).catch(attempt);
          }
          return attempt();
        }

        setProgress(1, ASSET_BASES.length > 1 ? 'Connecting…' : 'Loading engine…');
        pickBase().then(function (base) {
          assetBase = base;
          setProgress(1, 'Loading engine…');
          var engineReady = fetchWithProgress(assetBase + 'love.wasm?v=${loveWasmHash}', function (fraction) {
            setProgress(1 + fraction * (ENGINE_SHARE - 1), 'Loading engine… ' + Math.round(fraction * 100) + '%');
          }).catch(function (error) {
            // Let the runtime fetch the engine itself if the preload failed.
            console.warn('engine preload failed: ' + ((error && error.message) || error));
            return null;
          });
          var packageReady = loadInlineScript(assetBase + 'game.js?v=${gameJsHash}');
          return Promise.all([engineReady, packageReady]);
        }).then(function (results) {
          if (results[0]) Module.wasmBinary = results[0];
          setProgress(ENGINE_SHARE, 'Loading game…');
          return loadInlineScript(assetBase + 'love.js?v=${loveJsHash}');
        }).then(function () {
          window.Love(Module);
        }).catch(function (error) {
          showError(String((error && error.message) || error));
        });

        // Fit the canvas whenever LÖVE sizes it (including the render size the game picks at
        // startup), and reveal the page even if the first-frame message never arrives.
        var fitted = '';
        var watchdog = false;
        setInterval(function () {
          if (canvas.width <= 300 && canvas.height <= 150) return;
          var size = canvas.width + 'x' + canvas.height;
          if (size !== fitted) { fitted = size; fitCanvas(); }
          if (!watchdog) { watchdog = true; setTimeout(hideLoader, 20000); }
        }, 250);

        document.addEventListener('touchmove', function (event) { event.preventDefault(); }, { passive: false });
        document.addEventListener('gesturestart', function (event) { event.preventDefault(); });
        window.addEventListener('keydown', function (event) {
          if ([32, 37, 38, 39, 40].indexOf(event.keyCode) > -1) event.preventDefault();
        }, false);
      })();
    </script>
  </body>
</html>
`;
}

const html = buildHtml(LOCAL_BASES);
fs.writeFileSync(file('index.html'), html);
fs.writeFileSync(file('singlefile.html'), buildHtml(CDN_BASES));
fs.writeFileSync(file('.nojekyll'), '');
// love.js's stock page theme is not used by the shell written above.
fs.rmSync(path.join(output, 'theme'), { recursive: true, force: true });
console.log('Customized loading screen, canvas scaling, and web shell in web_dist/index.html and singlefile.html');
