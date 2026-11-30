#!/bin/bash
for j in server check; do
  launchctl bootout "gui/$(id -u)/com.miami.$j" 2>/dev/null || true
  rm -f "$HOME/Library/LaunchAgents/com.miami.$j.plist"
done
echo "Background jobs removed (your lessons and words in data/ are kept)."
