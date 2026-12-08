# PlatformIO Firmware Project Template

A starting point for embedded firmware projects developed with [PlatformIO](https://platformio.org/).

**Use this repository as a GitHub template:** Settings → Template repository → check the box.

## Features

- PlatformIO configuration for ESP32 (easy to switch boards)
- Clean `src/` / `include/` / `lib/` structure
- Example main firmware with serial logging
- GitHub Actions CI that builds the firmware
- Automatically copies `firmware.bin` to `dist/`
- On version tags (`v*`), attaches the binary to a GitHub Release
- Content template for the personal website project collection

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

The CI workflow also copies it to:

```
dist/firmware.bin
```

You can download the artifact from the Actions run, or use the file directly with the ESP32 updater on the website.

### Automatic GitHub Release

Push a version tag to create a release with the binary attached:

```bash
git tag v0.1.0
git push origin v0.1.0
```

The workflow will build, place the bin in `dist/`, and publish it as a release asset. That URL can be used by the online flasher.

## Structure

```
├── platformio.ini
├── src/
│   └── main.cpp
├── include/
├── lib/
├── dist/                      # created by CI (firmware.bin)
├── .github/workflows/build.yml
└── website/
    └── project.md              # copy into your site content collection
```

## Website

The file `website/project.md` matches the project template used on [pooria-nek.github.io](https://pooria-nek.github.io). Copy it into `src/content/projects/` of the site repo when you want to publish the project.
