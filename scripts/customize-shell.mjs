import fs from 'node:fs';
import path from 'node:path';

const output = path.resolve('web_dist');
const indexPath = path.join(output, 'index.html');
let html = fs.readFileSync(indexPath, 'utf8');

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
      })();
    </script>`;
html = html.replace('</body>', `${script}\n  </body>`);
fs.writeFileSync(indexPath, html);
fs.writeFileSync(path.join(output, '.nojekyll'), '');
console.log('Customized responsive single-threaded web shell in web_dist/index.html');
