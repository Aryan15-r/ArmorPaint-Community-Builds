ArmorPaint Compiled
==================

Unofficial Windows builds of [ArmorPaint](https://armorpaint.org), compiled from the official source code by GitHub Actions.

![ArmorPaint](https://armorpaint.org/img/git.jpg)

This repository is focused on **the latest version of ArmorPaint**, not a catalogue of older releases. It automatically builds the current official [ArmorPaint source](https://github.com/armory3d/armorpaint) for Windows x64 and publishes the compiled application. The goal is to keep one straightforward download up to date as upstream development moves forward.

**Download:** [Latest Windows x64 build](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/releases/tag/latest)

**Build status:** [GitHub Actions](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/actions)

**Official project:** [armorpaint.org](https://armorpaint.org)

*Note: These are unofficial community builds. This repository is not affiliated with or endorsed by the ArmorPaint or Armory3D developers. Builds are provided as-is and may be less stable than official distributed builds.*

Build ArmorPaint
----------------

The build is made from the official upstream repository:

[https://github.com/armory3d/armorpaint](https://github.com/armory3d/armorpaint)

The workflow checks out the upstream source, including its submodules, prepares the Windows build environment, compiles the application and packages the executable with its runtime data.

The build currently targets:

- Windows x64
- Release configuration
- GitHub Actions Windows Server 2022 runner

The resulting ZIP is intended to be portable. Extract the archive and keep `ArmorPaint.exe` together with the `data` directory.

Download and run
----------------

1. Open the [latest release](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/releases/tag/latest).
2. Download `ArmorPaint-Windows-x64.zip`.
3. Extract the ZIP file.
4. Open the extracted folder.
5. Run `ArmorPaint.exe`.

Do not move the executable away from the `data` folder. Both are required for the application to run correctly.

*Compatibility depends on your Windows version, graphics hardware, drivers and the requirements of the upstream project. A successful build does not guarantee that it will work on every system.*

Automatic updates
-----------------

This repository checks the official upstream repository automatically every day and follows its latest development branch (`main`) by default. It is intended to provide the newest successfully compiled Windows build, rather than maintain separate download channels for legacy ArmorPaint versions.

When a new upstream commit is detected, GitHub Actions starts a new Windows build. After a successful build, the workflow publishes a versioned release and updates the rolling **latest** release.

If the upstream source has not changed since the previous scheduled build, the workflow skips the duplicate build.

You can also start a build manually:

1. Open the [Actions page](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/actions).
2. Select **Build ArmorPaint (Windows x64)**.
3. Select **Run workflow**.
4. Choose the upstream branch, tag or commit to build. The default is `main`.
5. Start the workflow.

*Automatic publishing only happens when the build and validation steps complete successfully.*

Building on Windows
-------------------

The automated workflow is the recommended way to get a compiled build. To compile the official source locally, first install Git and Visual Studio 2022 with the Desktop development with C++ workload and the C++ Clang Compiler for Windows component. Install a Windows SDK supported by the upstream project.

Clone the official repository with its submodules:

```powershell
git clone --recurse-submodules https://github.com/armory3d/armorpaint.git
cd armorpaint\paint
```

Generate the Visual Studio project:

```powershell
..\base\make
```

Then open `build\ArmorPaint.sln` in Visual Studio and build **Release / x64**. From a Visual Studio Developer PowerShell, you can also use:

```powershell
msbuild build\ArmorPaint.sln /m /p:Configuration=Release /p:Platform=x64
```

The upstream build layout and requirements may change. Refer to the [official repository](https://github.com/armory3d/armorpaint) for current instructions.

Build information
-----------------

Every published release includes a `BUILD-INFO.txt` file containing the upstream source reference, full commit SHA, build timestamp, target platform, configuration and workflow URL.

The **latest** release is the main download and is updated whenever a newer upstream build succeeds. Versioned release entries may remain as build records for traceability, but this project does not maintain or recommend older versions as separate supported releases. For the current build, always use the [latest release](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/releases/tag/latest).

Troubleshooting
---------------

- If a build fails, open the corresponding [Actions run](https://github.com/Aryan15-r/ArmorPaint-Community-Builds/actions) and inspect the failed step.
- If the application does not start, check that the `data` folder is beside `ArmorPaint.exe`.
- If a new release is not published, check the packaging, validation and release-publishing steps in the workflow.
- When reporting an issue, include the Actions run URL and upstream commit SHA.

Official project and support
----------------------------

ArmorPaint is developed by the ArmorPaint / Armory3D contributors. For official information, documentation and project support, use the links below:

- [ArmorPaint official website](https://armorpaint.org)
- [ArmorPaint manual](https://armorpaint.org/manual)
- [Official source repository](https://github.com/armory3d/armorpaint)
- [Official issue tracker](https://github.com/armory3d/armorpaint/issues)

For upstream project questions, feature requests or application bugs, please contact the official project maintainers through their repository and community channels.

License and notices
-------------------

This repository contains build automation and documentation. It does not mirror the official ArmorPaint source repository.

ArmorPaint source code, product names, trademarks, assets and third-party materials remain subject to their respective owners and licenses. Review the upstream [license](https://github.com/armory3d/armorpaint/blob/main/LICENSE) and the included [NOTICE.md](NOTICE.md) before redistributing compiled builds.

The MIT License in this repository applies only to original build scripts and documentation. It does not replace or override the licenses that apply to ArmorPaint or its dependencies.

Contributing
------------

Suggestions and pull requests that improve the build workflow, packaging or documentation are welcome.

When opening an issue about a failed build, please provide the workflow run URL and the upstream commit SHA so the problem can be investigated.
