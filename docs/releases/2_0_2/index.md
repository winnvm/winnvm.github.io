---
layout: default
title: v2.0.2
parent: Releases
nav_order: 94
has_children: true
---

# Release Notes

This maintenance release fixes multi-architecture MSI packaging and updates release verification:

1. **Multi-Architecture MSI Build Isolation:** Isolated `IntermediateOutputPath` by `$(InstallerPlatform)` and `$(Configuration)` in `WinNvm.Installer.wixproj` and passed `--no-incremental` in the release workflow so `win-x64` and `win-arm64` MSI builds no longer share intermediate artifacts.
2. **MSI Release Verification:** Added a pre-publish verification step in `.github/workflows/release.yaml` to fail if the `x64` and `arm64` MSI hashes match, verify each MSI's `SummaryInformation` `Template` architecture, and extract each MSI via `msiexec /a` to verify the embedded `WinNvm.exe` hash and PE machine header.
3. **Version Metadata:** Updated assembly and package version metadata to `2.0.2`.
