#!/bin/bash
# Minifica el JS y el CSS que se publican (política de seguridad, INFO-02).
# Los originales se editan como siempre y no se publican (_config.yml, exclude).
# Ejecutar después de cada cambio en cualquiera de estos cuatro archivos.
set -euo pipefail
cd "$(dirname "$0")"
ESBUILD="npx --yes esbuild@0.25.5"
$ESBUILD js/main.js --minify --legal-comments=none --log-level=warning --outfile=js/main.min.js
$ESBUILD scroll-kit/js/scroll-kit.js --minify --legal-comments=none --log-level=warning --outfile=scroll-kit/js/scroll-kit.min.js
$ESBUILD css/estilos.css --minify --legal-comments=none --log-level=warning --outfile=css/estilos.min.css
$ESBUILD scroll-kit/css/scroll-kit.css --minify --legal-comments=none --log-level=warning --outfile=scroll-kit/css/scroll-kit.min.css
echo "Minificado: js/main.min.js, scroll-kit/js/scroll-kit.min.js, css/estilos.min.css, scroll-kit/css/scroll-kit.min.css"
