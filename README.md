# godot-xbox-devmode `v4.6`

Open-source, NDA-free **Xbox One & Xbox Series X|S Developer Mode** export templates (`platform/uwp`) and one-click `.appx` / `.msix` exporter addon for **Godot Engine 4.6**.

> **Target Branch:** Godot `4.6` (Direct3D 12 `Forward+`/`Mobile` & ANGLE `gl_compatibility` over `C++/WinRT` UWP `x64`).

## Overview

- **Runtime (`platform/uwp/` + `patches/`):** UWP `x64` (`C++/WinRT`) export templates targeting Xbox Developer Mode using Direct3D 12 / ANGLE (GLES 3.0 -> D3D11), `Windows.Gaming.Input`, and XAudio2/WASAPI.
- **Editor Addon (`addons/xbox_devmode_export/`):** `EditorExportPlatformExtension` plugin to package `.pck` + runtime into a signed `.appx` / `.msix` and deploy wirelessly to the **Xbox Device Portal** (`https://<xbox-ip>:11443`).
- **Cross-Platform Packaging:** Works without NDA-restricted GDK tools, supporting automated self-signed `.pfx` certificate generation and packaging.

## Quick Commands

```sh
make help        # List available build and utility targets
make toolchain   # Set up UWP x64 build environment
make templates   # Build Godot 4.6 UWP x64 export templates
make cert        # Generate self-signed Dev Mode certificate
make clean       # Remove local build artifacts
```

## Legal & NDA-Free Notice

This project uses **100% public, freely available SDKs and open-source tools** (public Windows 10/11 SDK, `C++/WinRT`, Direct3D 12, ANGLE). No proprietary or NDA-bound Microsoft Xbox GDK console libraries or keys are used or distributed.

## Documentation

- [Architecture Overview](docs/ARCHITECTURE.md)
- [Contributing Guidelines](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)

## License

Licensed under the [MIT License](LICENSE.md).
