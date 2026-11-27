# godot-xbox-devmode

Open-source, NDA-free **Xbox One & Xbox Series X|S Developer Mode** export templates (`platform/uwp`) and one-click `.appx` / `.msix` exporter addon for **Godot Engine**.

> **Branch Index (`versions`):** Because Godot `.pck` packages require a matching engine runtime version, each supported Godot release lives on its own dedicated branch. Select your Godot version below to view its source, packaging tools, and documentation.

## Supported Godot Versions

| Branch | Godot Version | Graphics Backend | Status |
| :--- | :--- | :--- | :--- |
| [`4.6`](../../tree/4.6) | Godot 4.6 | Direct3D 12 (`Forward+` / `Mobile`) & ANGLE (`gl_compatibility`) | Planned / Scaffold |

```sh
# Clone a specific Godot version branch directly:
git clone -b 4.6 https://github.com/albertolicea00/godot-xbox-devmode.git
```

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
