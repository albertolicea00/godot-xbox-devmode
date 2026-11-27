# godot-xbox-devmode

Open-source, NDA-free **Xbox One & Xbox Series X|S Developer Mode** export templates (`platform/uwp`) and one-click `.appx` / `.msix` exporter addon for **Godot Engine**.

> **Branch Index (`versions`):** Because Godot `.pck` packages require a matching engine runtime version, each supported Godot 4+ release lives on its own dedicated branch. Select your Godot version below to view its source, packaging tools, and documentation.

## Supported Godot Versions

| Branch | Godot Version | Graphics Backend | Status |
| :--- | :--- | :--- | :--- |
| [`4.6`](../../tree/4.6) | Godot 4.6 | Direct3D 12 (`Forward+` / `Mobile`) & ANGLE (`gl_compatibility`) | Planned / Scaffold |

```sh
# Clone a specific Godot version branch directly:
git clone -b 4.6 https://github.com/albertolicea00/godot-xbox-devmode.git
```

---

## Background & Context

### 1. Why Is Godot 3 Not Included Here?

**Godot 3 (`3.5` / `3.6`) already includes native UWP (`x64`) export templates out of the box** (using ANGLE to translate GLES2/GLES3 to Direct3D 11).

If you are using Godot 3 today, you do not need a custom engine port to run on Xbox Developer Mode:
1. Export your project using Godot 3's built-in **UWP (`x64`)** preset to produce an `.appx`.
2. Repackage and self-sign the `.appx` to fix Godot 3's broken blockmap/manifest output using community scripts like [`godot-appx-repackager`](https://github.com/panreyes/godot-appx-repackager) (or `MakeAppx` + `SignTool` from the Windows SDK).
3. Upload the signed `.appx` through your browser to the **Xbox Device Portal** (`https://<xbox-ip>:11443`).

### 2. Why Did Godot 4 Remove Official UWP Support?

When transitioning from Godot 3 to Godot 4, the core team deleted `platform/uwp` due to several converging factors:
- **Microsoft Phased Out UWP for Desktop & Commercial Games:** Microsoft opened the PC Microsoft Store to standard `Win32` (`.exe`) apps and moved commercial Xbox publishing to the NDA-restricted **Microsoft GDK** (*ID@Xbox*), leaving UWP mainly for **Xbox Developer Mode** sideloading.
- **Vulkan-Only Launch in Godot 4.0:** Godot 4's rewritten rendering architecture launched around **Vulkan**, which Xbox/UWP does not support (DirectX 11/12 only). Native **Direct3D 12** and **ANGLE (GLES 3.0 -> D3D11)** were only added later in Godot 4.2/4.3 — long after `platform/uwp` (and its deprecated `C++/CX` codebase) had already been removed due to lack of maintainers.
- **C# Migration to .NET 6+:** Moving away from legacy Mono to modern .NET 6/8 dropped out-of-the-box UWP targets at the time.

### 3. How Do People Run Godot 4 Games on Xbox Today (Without This Project)?

First, **standard Windows `.exe` or `.msi` exports cannot run on an Xbox**: even though Xbox OS shares a Windows-derived `x86_64` kernel, Xbox Developer Mode strictly blocks desktop `Win32` executables and `.msi` installers, accepting only sandboxed **`Windows.Universal` (`.appx` / `.msix`)** packages.

Because Godot 4 has no UWP export target, developers currently face only two options:
1. **Commercial NDA Ports (Not Open / Not for Homebrew):** Apply to *ID@Xbox* under NDA and pay for proprietary **Microsoft GDK** console ports (e.g., via W4 Games or porting studios) to build `.msixvc` packages.
2. **The HTML5 + `WebView2` Browser Wrapper Workaround:** Export the Godot 4 project to **Web (HTML5 / WebAssembly)**, embed those web files inside a blank Visual Studio UWP app running an Edge **`WebView2`** browser control, and package that browser wrapper as an `.appx` / `.msix` for Dev Mode. While workable for very small 2D games, running inside a browser wrapper introduces heavy WebGL/WASM overhead, audio/shader quirks, threading (`SharedArrayBuffer`) hurdles, tighter memory limits, and poor 3D performance.

**What `godot-xbox-devmode` solves:** Now that Godot 4.3+ natively includes **Direct3D 12** and **ANGLE** inside the engine, this project restores a **true native C++ (`C++/WinRT`) UWP runtime** and one-click `.appx`/`.msix` packager — delivering native GPU/CPU performance on Xbox One & Series X|S Dev Mode with zero HTML5 wrappers and zero NDAs.

---

## Supporting New Godot Releases (e.g. `4.7+`)

When a new Godot release comes out:

1. Create the new branch from the closest sibling branch (e.g., `git checkout -b 4.7 4.6`) to reuse existing platform code and addon tooling.
2. Update `thirdparty/godot`, `GODOT_VERSION`, and any minimal `#ifdef UWP_ENABLED` patches, while keeping `4.6` frozen for users still on that version.
3. Register the new branch in the table above on `versions`, and use `git cherry-pick` to share engine-agnostic fixes across active branches (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## What's Inside Each Version Branch

- **Runtime (`platform/uwp/` + `patches/`):** UWP `x64` (`C++/WinRT`) export templates targeting Xbox One & Series X|S Developer Mode via Direct3D 12 / ANGLE, `Windows.Gaming.Input` (with impulse trigger rumble), and WASAPI / XAudio2.
- **Editor Addon (`addons/xbox_devmode_export/`):** Editor export plugin to generate a valid `AppxManifest.xml`, clean `AppxBlockMap.xml`, SHA-256 self-signed `.appx` / `.msix`, and upload wirelessly to the **Xbox Device Portal** (`https://<xbox-ip>:11443`).
- **Automated CI & Packaging:** Reproducible `x64` template builds and cross-platform signing scripts without requiring NDA-bound GDK tools.

## Legal & NDA-Free Notice

This project uses **100% public, freely available SDKs and open-source tools** (public Windows 10/11 SDK, `C++/WinRT`, Direct3D 12, ANGLE). No proprietary or NDA-bound Microsoft Xbox GDK console libraries or keys are used or distributed.

## Community & Governance

- [Contributing Guidelines](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [MIT License](LICENSE.md)
