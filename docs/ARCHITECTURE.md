# Architecture Overview

`godot-xbox-devmode` provides open-source, NDA-free **Xbox One & Xbox Series X|S Developer Mode** export templates and `.appx` / `.msix` packaging tools for **Godot Engine 4.6**.

> **Target Branch:** Godot `4.6` (`thirdparty/godot` pinned to `4.6`, restoring a modern `C++/WinRT` `platform/uwp` backend bridged to Godot 4.6's built-in Direct3D 12 and ANGLE GLES 3.0 renderers).

## 1. Design Constraints

- **100% NDA-Free:** Built strictly against the public Windows 10/11 SDK (`C++/WinRT` / `Windows.Universal` target family), Direct3D 12, and ANGLE — zero NDA-restricted Microsoft GDK console headers or binaries.
- **Upgradeable Layout:** Upstream Godot (`4.6`) stays unmodified as a submodule (`thirdparty/godot`). Xbox/UWP platform code lives in `platform/uwp/`, with minimal `#ifdef UWP_ENABLED` adjustments stored in `patches/`.
- **Frictionless Dev Mode Sideloading:** Generates valid `AppxManifest.xml` (`TargetDeviceFamily Name="Windows.Universal"`), clean `AppxBlockMap.xml`, SHA-256 self-signed `.appx`/`.msix` packages, and uploads directly via the Xbox Device Portal REST API.

## 2. Planned Repository Structure

```text
godot-xbox-devmode/
├── addons/xbox_devmode_export/  # EditorExportPlatformExtension (.appx/.msix + Device Portal)
├── docs/                        # Architecture & technical notes
├── patches/                     # Minimal #ifdef UWP_ENABLED engine patches
├── platform/uwp/                # OS_UWP, DisplayServerUWP (CoreWindow), D3D12/ANGLE, Audio, Gamepad
├── samples/                     # Smoke-test Godot 4.6 project
└── thirdparty/godot/            # Pinned Godot 4.6 submodule
```

## 3. Runtime Subsystems (`platform/uwp/`)

| Component | Windows / UWP API | Responsibility |
| :--- | :--- | :--- |
| `OS_UWP` | `C++/WinRT` (`CoreApplication`) | App lifecycle, suspend/resume, `res://` package root, `user://` -> `ApplicationData::LocalFolder` |
| `DisplayServerUWP` | `CoreWindow` + D3D12 / `ANGLE` (EGL/GLES3) | `CreateSwapChainForCoreWindow` (1080p/1440p/4K) bound to `RenderingDeviceDriverD3D12` & `RasterizerGLES3` |
| `AudioDriverUWP` | `WASAPI` / `XAudio2` | Low-latency stereo/surround PCM audio output |
| `JoypadUWP` | `Windows.Gaming.Input` (`Gamepad`) | Up to 4 Xbox controllers, sticks, triggers, standard rumble + impulse trigger motors |

## 4. `.appx` / `.msix` Export & Sideload Flow (`addons/xbox_devmode_export/`)

1. Export Godot (`4.6`) project resources (`game.pck`) alongside the prebuilt UWP `x64` template binary and required runtime DLLs (`ANGLE` / D3D12 Agility / `dxil.dll`).
2. Generate Xbox-compliant `AppxManifest.xml` (Publisher CN matching signing cert, `uap:VisualElements` tiles, `Windows.Universal` device family).
3. Pack directory into a valid `.msix` / `.appx` (generating a clean `AppxBlockMap.xml`) and sign with a SHA-256 self-signed `.pfx` certificate.
4. Optionally upload `.appx`/`.msix` (+ `.cer` / VCLibs dependency if needed) directly to `https://<xbox-ip>:11443` (Xbox Device Portal).

## 5. Planned Stages

0. **Discovery & SDK Audit:** Audit Godot `4.6` `drivers/d3d12` (`HWND` vs `CoreWindow` swapchain creation) and `drivers/gles3` (`ANGLE` EGL surface) against UWP `x64` APIs.
1. **Toolchain & Minimal UWP PoC:** Build standalone `C++/WinRT` `CoreWindow` + D3D12 `.appx` and verify sideloading structure.
2. **Core OS & Filesystem (`OS_UWP`):** Lifecycle, threads, `LocalFolder` saves, and `.pck` boot.
3. **Graphics Bring-up (`DisplayServerUWP`):** Bind Godot `4.6` D3D12 and ANGLE GLES3 renderers to `CoreWindow`.
4. **Audio & Input:** `WASAPI`/`XAudio2` + `Windows.Gaming.Input` (including Xbox trigger rumble).
5. **Editor Addon & CI:** One-click `.appx`/`.msix` export, signing, Device Portal upload, and GitHub Actions (`windows-latest`) template builds.
