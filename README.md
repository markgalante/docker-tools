# docker-tools

Personal Docker maintenance scripts.

## Scripts

### `docker-cleanup.sh`

Checks Docker storage usage, then clears stopped containers, unused images, and build cache. Volumes are intentionally skipped to avoid nuking local dev databases.

**Usage — run locally:**
```bash
./docker-cleanup.sh
```

**Usage — run directly from GitHub (pinned to a release tag):**
```bash
bash <(curl -fsSL https://raw.githubusercontent.com/markgalante/docker-tools/v1.0.0/docker-cleanup.sh)
```

**Alias (add to `~/.zshrc`):**
```bash
alias docker_cleanup='bash <(curl -fsSL https://raw.githubusercontent.com/markgalante/docker-tools/v1.0.0/docker-cleanup.sh)'
```

> **Why `bash <(...)` instead of `curl ... | bash`?**
> When you pipe (`|`) curl into bash, both curl and bash share the same input channel (`stdin`). This means when the script tries to read your keypress for the confirmation prompt, `stdin` is already busy being fed the script — so the prompt gets skipped and defaults to "N" (aborted).
>
> `<(curl ...)` is called **process substitution**. It runs curl in a subprocess and hands the result to bash as if it were a file, leaving `stdin` free for your keyboard input. The confirmation prompt works as expected.

## Safety

- The alias is pinned to a specific release tag (e.g. `v1.0.0`), so you always run a known, reviewed version
- To upgrade, update the tag in your alias after reviewing the new release
- Never use `curl | bash` against a branch like `main` — it's a moving target
