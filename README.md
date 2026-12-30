# BimTools.NWCcollector

**BIM Tools NWC Folder Collector** — a Navisworks plug-in that collects NWC files from repeated folder names and builds one NWD per name.

> Built by **BIM TOOLS** | Author: [@amdghedy](https://github.com/amdghedy)

---

## Download (Windows x64) — all Navisworks versions

Pre-built bundles for Navisworks **2020-2026** are published on the
[Releases page](https://github.com/amdghedy/BimTools.NWCcollector/releases):

| Navisworks version | Release asset |
|---|---|
| 2020 | `BIMTools.NwcFolderCollector-NW2020.zip` |
| 2021 | `BIMTools.NwcFolderCollector-NW2021.zip` |
| 2022 | `BIMTools.NwcFolderCollector-NW2022.zip` |
| 2023 | `BIMTools.NwcFolderCollector-NW2023.zip` |
| 2024 | `BIMTools.NwcFolderCollector-NW2024.zip` |
| 2025 | `BIMTools.NwcFolderCollector-NW2025.zip` |
| 2026 | `BIMTools.NwcFolderCollector-NW2026.zip` |

### Install

1. Download the ZIP matching your Navisworks version.
2. Extract `BIMTools.NwcFolderCollector.bundle` to:
   `%ProgramData%\Autodesk\ApplicationPlugins\`
3. Restart Navisworks and open **BIM TOOLS > NWC Folder Collector**.

The release workflow builds and packages every version automatically on each `v*` tag or by manual dispatch.

---

## Repository Structure

The `NW2026/` source is the current **version 2** codebase and can build for every supported Navisworks year by passing
`-p:NavisworksVersion=2020..2026`. The original `NW2025/` and `NW2026/` folders are kept for reference.

| Folder | Target Version | .NET Target |
|--------|---------------|-------------|
| [`NW2026/`](./NW2026) | Navisworks Manage **2020-2026** (default 2026) | .NET Framework 4.7 (2020) / 4.8 (2021-2026) |
| [`NW2025/`](./NW2025) | Navisworks Manage **2025** | .NET Framework 4.8 |

---

## Quick Start (from source)

Requirements: .NET SDK. Navisworks reference assemblies are restored from NuGet packages
(`Chuongmep.Navis.Api.Autodesk.Navisworks.Api` / `Automation`), so a local Navisworks installation is not required to compile.

```powershell
cd NW2026
.\build.ps1 -NavisworksVersion 2026
.\deploy.ps1 -NavisworksVersion 2026
```

Build for another version by changing the year, for example:

```powershell
.\build.ps1 -NavisworksVersion 2025
.\deploy.ps1 -NavisworksVersion 2025
```

The bundle is created at `NW2026/dist/NW<version>/BIMTools.NwcFolderCollector.bundle`.

---

## Projects

Each source folder contains:

- **BIMTools.NwcCollector.Core** — Shared business logic (folder scanning, NWD grouping)
- **BIMTools.NwcCollector.Launcher** — Navisworks plug-in entry point + ribbon UI
- **BIMTools.NwcCollector.Worker** — Headless automation worker (Roamer.exe-based)

---

## Requirements

- Windows 10/11 (64-bit)
- Autodesk Navisworks Manage 2020-2026 (use the matching bundle)
- .NET Framework 4.7 (2020) / 4.8 (2021-2026)
- .NET SDK (for building from source)

---

## License

License not yet specified. Contact the maintainer before redistributing.
