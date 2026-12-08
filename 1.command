#!/bin/bash
cd "$(dirname "$0")" || exit 1

# Load GH_USER and GH_TOKEN
[ -f .env ] || { echo ".env not found"; exit 1; }
set -a; source .env; set +a
[ -n "$GH_USER" ] && [ -n "$GH_TOKEN" ] || { echo "GH_USER or GH_TOKEN missing in .env"; exit 1; }

# Never commit the token
grep -qxF ".env" .gitignore 2>/dev/null || echo ".env" >> .gitignore
git rm --cached .env -q 2>/dev/null

git init -b main -q 2>/dev/null
git config user.name  "Your Name"
git config user.email "you@edweek.org"

git remote remove origin 2>/dev/null
git remote add origin "https://github.com/EdW-DXO/Roles.git"

git add -A
git commit -m "Update roles" || true

# Use the token only for this push; ignore the keychain (epedev1)
git -c credential.helper= \
    -c credential.helper='!f() { echo "username=$GH_USER"; echo "password=$GH_TOKEN"; }; f' \
    push -u origin main