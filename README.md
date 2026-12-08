# PlatformIO Firmware Project Template

A starting point for embedded firmware projects developed with [PlatformIO](https://platformio.org/).

**Use this repository as a GitHub template:** Settings → Template repository → check the box.

## Features

- PlatformIO configuration for ESP32 (easy to switch boards)
- Clean `src/` / `include/` / `lib/` structure
- Example main firmware with serial logging
- GitHub Actions CI that builds the firmware
- Copies `firmware.bin` to `dist/`
- On version tags (`v*`), attaches the binary to a GitHub Release
- Website project content template (with image support)

## Quick start

1. Click **Use this template** (or fork) on GitHub.
2. Clone your new repository.
3. Open in VS Code / Cursor with the PlatformIO extension.
4. Edit `platformio.ini` for your board if needed.
5. Build and upload:

```bash
pio run -t upload
pio device monitor
```

## Getting the `.bin` for the online flasher

After a successful build the binary is at:

```
.pio/build/esp32dev/firmware.bin
```

The CI workflow also copies it to `dist/firmware.bin`.

### Automatic GitHub Release

```bash
git tag v0.1.0
git push origin v0.1.0
```

The workflow builds, places the bin in `dist/`, and publishes it as a release asset. That URL can be used by the online flasher.

## Website

`website/project.md` matches the current project template on the site (including optional cover and inline images).

1. Put images in the website’s `public/images/` folder.
2. Copy `website/project.md` to `src/content/projects/` on the site repo.
3. Fill in the frontmatter and set `draft: false`.

## Structure

```
├── platformio.ini
├── src/
│   └── main.cpp
├── include/
├── lib/
├── dist/                      # created by CI
├── .github/workflows/build.yml
├── scripts/copy-bin.sh
└── website/
    └── project.md
```
