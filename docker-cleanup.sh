#!/usr/bin/env bash
set -euo pipefail

echo "=============================="
echo "  Docker Storage Report"
echo "=============================="
docker system df

echo ""
echo "This will remove:"
echo "  - All stopped containers"
echo "  - All unused images"
echo "  - All build cache"
echo ""
echo "Volumes will NOT be touched."
echo ""
read -rp "Proceed? [y/N] " confirm

if [[ "$confirm" =~ ^[Yy]$ ]]; then
  echo ""
  echo "Pruning containers..."
  docker container prune -f

  echo "Pruning images..."
  docker image prune -af

  echo "Pruning build cache..."
  docker builder prune -af

  echo ""
  echo "=============================="
  echo "  After Cleanup"
  echo "=============================="
  docker system df
else
  echo "Aborted. Nothing was deleted."
fi
