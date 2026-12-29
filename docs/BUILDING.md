# Local Windows build notes

These instructions are a reference. Always check the upstream README for changes.

## Prerequisites

- Git with submodule support.
- Visual Studio 2022 with Desktop development with C++.
- The Visual Studio **C++ Clang Compiler for Windows** component.
- A Windows SDK supported by upstream.

## Build

Clone the official source:

```powershell
git clone --recurse-submodules https://github.com/armory3d/armorpaint.git
cd armorpaint\paint
```

Generate the Visual Studio project:

```powershell
..\base\make
```

Open `build\ArmorPaint.sln` in Visual Studio and build **Release / x64**. Alternatively, from a Visual Studio Developer PowerShell:

```powershell
msbuild build\ArmorPaint.sln /m /p:Configuration=Release /p:Platform=x64
```

The exact output layout can change with upstream revisions. The packaging workflow expects generated runtime assets under `paint\build\out\data` and locates the compiled executable in the generated Release output.

The executable must be next to the generated `data` directory. Do not distribute the executable alone.

Authoritative instructions: https://github.com/armory3d/armorpaint
