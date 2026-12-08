---
# Copy this file to src/content/projects/your-project-slug.md on the website
# Remove this comment after filling in.

title: "Project Name"
description: "Short description of the hardware / firmware project."
language: en
status: active
technologies:
  - PlatformIO
  - ESP32
  - C++
repository: https://github.com/Pooria-nek/your-repo
startDate: 2026-12-08
tags: [firmware, embedded, esp32]
draft: true
cover: /images/project-cover.jpg
---

## Summary

What the device does and why it was built.

![Board or device photo](/images/project-photo.jpg)

## Hardware

- **MCU:** ESP32
- **Peripherals:** ...
- **Power:** ...

## Firmware

Developed with [PlatformIO](https://platformio.org/).

```bash
pio run -t upload
pio device monitor
```

The CI workflow builds `firmware.bin` into `dist/` and attaches it to GitHub Releases on version tags (`v*`). That release asset can be used by the online flasher.

## Features

- Feature one
- Feature two

## Repository

Source, issues, and releases: [GitHub](https://github.com/Pooria-nek/your-repo)

## Notes

Any extra details or related posts.
