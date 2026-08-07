#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

# Kill any existing process on port 3000 to avoid "port already in use" errors
kill $(lsof -t -i :3000) 2>/dev/null || true

echo "Starting AI Office 3D Virtual Workspace..."
echo "Open http://localhost:3000 in your browser to view the 3D office."

# Serve the 'public' directory using Python's built-in HTTP server
python3 -m http.server 3000 --directory public
