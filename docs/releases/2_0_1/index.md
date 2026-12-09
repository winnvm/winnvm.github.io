---
layout: default
title: v2.0.1
parent: Releases
nav_order: 95
has_children: true
---

# Release Notes

This maintenance release includes security hardening, code cleanup, and repository documentation updates:

1. **Regex Match Timeout Hardening:** Added a 1-second match timeout (`RegexMatchTimeout`) to `VersionFolderRegex` and `SHASUMS256.txt` parsing in `NvmUtils` to guard against regular expression denial-of-service (ReDoS).
2. **Code Cleanup:** Simplified `Program.cs` by removing redundant `using` directives covered by implicit usings, and removed an unused `deviceid` file.
3. **Documentation & Metadata:** Added project `README.md` documentation and updated assembly/package version metadata to `2.0.1`.
