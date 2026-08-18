#!/usr/bin/env bash
set -euo pipefail

mkdir -p public

if [[ ! -f public/index.html ]]; then
  cat > public/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>sagar</title>
    <style>
      body {
        font-family: system-ui, sans-serif;
        max-width: 40rem;
        margin: 4rem auto;
        padding: 0 1rem;
        line-height: 1.5;
      }
    </style>
  </head>
  <body>
    <h1>sagar development environment</h1>
    <p>Cloud Agent setup is working.</p>
  </body>
</html>
EOF
fi

node --version
python3 --version
git rev-parse --is-inside-work-tree

echo "Install complete"
