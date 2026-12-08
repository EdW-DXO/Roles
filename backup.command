#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR" || exit 1

# ================================================
# === PROJECT CONFIG (Edit here) ===
# ================================================
PROJECT_NAME="Roles"
INCLUDES="*.html"

bash "$SCRIPT_DIR/../start-backup.command" "$PROJECT_NAME" "$INCLUDES"
