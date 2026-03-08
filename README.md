# docker-tools

Personal Docker maintenance scripts.

## Scripts

### `docker-cleanup.sh`

Checks Docker storage usage, then clears stopped containers, unused images, and build cache. Volumes are intentionally skipped to avoid nuking local dev databases.

**Usage:**
```bash
./docker-cleanup.sh
```
