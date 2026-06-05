#!/bin/bash

# ==============================================================================
# ENVIRONMENT AND TARGET BACKUP DIRECTORY PATH CONFIGURATIONS
# ==============================================================================
REPO_DIR="/ollama_backend"
APP_DIR="/ollama_backend/app"
SAMBA_DIR="/mnt/media/backups/docker"
USB_DIR="/mnt/MiniUSB/docker"

BACKUP_NAME="ollama_backend_$(date +%Y%m%d_%H%M%S).tar.gz"
BACKUP_TMP="/tmp/$BACKUP_NAME"

# Prompt for a commit message so your GitHub history is clean
echo "Enter a brief description of the upgrade/changes you made:"
read -r commit_msg

if [ -z "$commit_msg" ]; then
    commit_msg="Manual system upgrade and backup snapshot"
fi

echo "Archiving configuration layout (excluding massive data models)..."
# Pack application configurations, Dockerfile, and scripts while ignoring the data blobs
tar -czf "$BACKUP_TMP" -C "$REPO_DIR" --exclude='.git' --exclude='data' .

# --- Distribution to Storage ---
if [ -d "$SAMBA_DIR" ]; then
    cp "$BACKUP_TMP" "$SAMBA_DIR/"
    echo "✅ Backed up to Samba Share."
else
    echo "⚠️ Warning: Samba Share directory not found, skipping."
fi

if [ -d "$USB_DIR" ]; then
    cp "$BACKUP_TMP" "$USB_DIR/"
    echo "✅ Backed up to USB Drive."
else
    echo "⚠️ Warning: USB Drive directory not found, skipping."
fi

rm "$BACKUP_TMP"

# --- Codebase Version Control ---
echo "Pushing configuration updates to GitHub..."
cd "$REPO_DIR"
git add .
git commit -m "$commit_msg"
git push origin main
echo "✅ Public codebase pushed to GitHub."

# --- Restart Application ---
echo "Rebuilding and restarting ollama_backend container safely..."
docker compose up -d --build

echo "🚀 Upgrade, configuration backups, and GitHub deployment complete!"

