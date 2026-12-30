import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

const output = path.resolve('web_dist');
const indexPath = path.join(output, 'index.html');
let html = fs.readFileSync(indexPath, 'utf8');

// GitHub Pages caches assets aggressively and cannot send custom headers. Stamp the
// data/package/script URLs with a content hash so a cached game.js never pairs with a
// different game.data (which makes LÖVE see a truncated .love archive).
const dataHash = crypto.createHash('sha256')
  .update(fs.readFileSync(path.join(output, 'game.data')))
  .digest('hex').slice(0, 12);
const gameJsPath = path.join(output, 'game.js');
let gameJs = fs.readFileSync(gameJsPath, 'utf8');
if (gameJs.includes("var REMOTE_PACKAGE_BASE = 'game.data';")) {
  gameJs = gameJs.replace("var REMOTE_PACKAGE_BASE = 'game.data';", `var REMOTE_PACKAGE_BASE = 'game.data?v=${dataHash}';`);
  fs.writeFileSync(gameJsPath, gameJs);
}
const gameJsHash = crypto.createHash('sha256').update(fs.readFileSync(gameJsPath)).digest('hex').slice(0, 12);
html = html.replace('src="game.js"', `src="game.js?v=${gameJsHash}"`);
html = html.replace('src="love.js"', 'src="love.js?v=11.4.1"');

const style = `
    <style>
      html, body { width: 100%; height: 100%; margin: 0; overflow: hidden; background: #101820; }
      body { display: flex; align-items: center; justify-content: center; }
      center { width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; }
      center > div { width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; }
      h1, footer { display: none !important; }
      #canvas { display: block; margin: auto; touch-action: none; outline: none;
        width: auto !important; height: auto !important;
        max-width: 100vw; max-height: 100vh; }
      #loadingCanvas { position: fixed; inset: 0; width: 100vw; height: 100vh; z-index: 2; }
      #web-error { display: none; position: fixed; inset: 1rem; z-index: 5; overflow: auto;
        padding: 1rem; background: #300; color: #fff; white-space: pre-wrap; font: 14px/1.4 monospace; }
    </style>`;
html = html.replace('</head>', `${style}\n  </head>`);

const script = `
    <pre id="web-error"></pre>
    <pre id="web-log" style="display:none;position:fixed;left:0;top:0;z-index:9;max-width:100vw;max-height:45vh;overflow:auto;margin:0;padding:6px;background:rgba(0,0,0,.8);color:#9f9;font:11px/1.3 monospace;white-space:pre-wrap;"></pre>
    <script>
      (() => {
        document.addEventListener('touchmove', event => event.preventDefault(), { passive: false });
        document.addEventListener('gesturestart', event => event.preventDefault());
        function showError(message) {
          const box = document.getElementById('web-error');
          box.style.display = 'block';
          box.textContent += message + '\\n';
        }
        window.addEventListener('error', event => showError(event.message || String(event.error)));
        window.addEventListener('unhandledrejection', event => showError(String(event.reason)));
        const logBox = document.getElementById('web-log');
        const showLog = new URLSearchParams(location.search).has('debug');
        if (showLog) logBox.style.display = 'block';
        function append(kind, args) {
          let text;
          try { text = Array.prototype.map.call(args, a => typeof a === 'string' ? a : (a && a.stack) || JSON.stringify(a)).join(' '); }
          catch (e) { text = String(args[0]); }
          if (!text) return;
          if (showLog) { logBox.textContent += '[' + kind + '] ' + text + '\\n'; logBox.scrollTop = logBox.scrollHeight; }
          if (/Error:|stack traceback|Syntax error|assertion failed/i.test(text)) showError(text);
        }
        ['log', 'warn', 'error'].forEach(kind => {
          const orig = console[kind].bind(console);
          console[kind] = function () { append(kind, arguments); orig.apply(console, arguments); };
        });
        if (window.Module) {
          const origPrint = Module.print;
          Module.print = function (text) { append('out', [text]); if (origPrint) origPrint(text); };
          const origErr = Module.printErr;
          Module.printErr = function (text) { append('err', [text]); if (origErr) origErr(text); };
        }
      })();
    </script>`;
html = html.replace('</body>', `${script}\n  </body>`);
fs.writeFileSync(indexPath, html);
fs.writeFileSync(path.join(output, '.nojekyll'), '');
console.log('Customized responsive single-threaded web shell in web_dist/index.html');
