# ArmorPaint Community Builds

Unofficial, automated Windows x64 builds of [ArmorPaint](https://armorpaint.org), compiled from the official upstream source using GitHub Actions.

> **Not affiliated with or endorsed by the ArmorPaint / Armory3D developers.** This repository contains build automation and documentation; it does not mirror the upstream source repository.

[![Build ArmorPaint (Windows x64)](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/actions/workflows/build-windows.yml/badge.svg)](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/actions/workflows/build-windows.yml)
[![Latest release](https://img.shields.io/github/v/release/Aryan15-r/ArmorPaint-Community-Builds?label=latest%20build)](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/releases/tag/latest)

## Download

**[Download the latest Windows x64 build](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/releases/tag/latest)**

1. Download `ArmorPaint-Windows-x64.zip`.
2. Extract the archive.
3. Keep `ArmorPaint.exe` and the `data` folder together.
4. Run `ArmorPaint.exe`.

These builds are provided as-is and may be less stable than official distributed builds. For official releases and to support development, visit [armorpaint.org](https://armorpaint.org).

## What this repository does

- Checks out the official `armory3d/armorpaint` repository at a selected upstream ref.
- Generates the Windows Visual Studio project using upstream `base/make`.
- Builds Release / x64 on a Windows GitHub Actions runner.
- Packages the executable together with exported runtime data.
- Validates the portable package before publishing.
- Publishes a versioned release and updates the rolling `latest` release.
- Checks upstream daily and skips a scheduled build when the same commit is already released.

## Build manually

1. Open the **Actions** tab.
2. Select **Build ArmorPaint (Windows x64)**.
3. Click **Run workflow**.
4. Leave upstream ref as `main`, or enter a branch, tag, or commit.
5. Click **Run workflow**.

Manual runs default to forcing a build. Scheduled runs skip a commit already published.

## Build provenance

Every release contains `BUILD-INFO.txt` with the official upstream ref, full commit SHA, build timestamp, platform, configuration and workflow URL.

Versioned releases use `build-YYYYMMDD-<upstream-sha>`. The `latest` release is a rolling download.

## Platform and compatibility

- Target: Windows x64.
- CI runner: Windows Server 2022.
- Configuration: Release.
- Intended user platform: Windows 10 x64 or newer, subject to upstream requirements.

A successful CI build does not guarantee compatibility with every Windows installation or graphics driver. Test builds before relying on them for production work.

## Troubleshooting

- **Compiler setup fails:** inspect the Visual Studio / Clang toolchain step.
- **Solution is missing:** inspect the upstream `base/make` generation step.
- **Executable is missing:** inspect MSBuild output and configuration/platform.
- **Application exits immediately:** ensure the `data` directory is beside `ArmorPaint.exe`.
- **Release is not updated:** inspect the release-publishing step and repository Actions permissions.

Workflow logs and available diagnostic files are attached to each run.

## Upstream project and licensing

ArmorPaint is developed by the Armory3D / ArmorPaint contributors. Product names, trademarks, source code, assets and original project rights remain with their respective owners.

- Upstream source: https://github.com/armory3d/armorpaint
- Official website: https://armorpaint.org
- Official manual: https://armorpaint.org/manual
- Upstream license: https://github.com/armory3d/armorpaint/blob/main/LICENSE

This repository does not mirror or bundle the upstream source tree. Review the upstream license and notices before redistributing compiled builds. See [NOTICE.md](NOTICE.md).

The MIT License in this repository applies only to original build automation and documentation, not to ArmorPaint or third-party materials.

## Contributing

Issues and pull requests improving build automation are welcome. Include the workflow run URL and upstream commit SHA when reporting a build failure.
