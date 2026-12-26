<!--
SPDX-FileCopyrightText: 2024-2026 tdsharp contributors <https://github.com/egramtel/tdsharp>

SPDX-License-Identifier: MIT
-->

Changelog
=========

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.8.72] - 2026-12-26
### Changed
- Update to [TDLib v1.8.72](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.72).

## [1.8.71] - 2026-11-25
### Changed
- Update to [TDLib v1.8.71](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.71).

## [1.8.70] - 2026-11-15
### Changed
- Update to [TDLib v1.8.70](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.70).

## [1.8.69] - 2026-11-01
### Changed
- Update to [TDLib v1.8.69](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.69).
- **(Breaking!)** `Object.Extra` has been renamed to `Object.ExtraData`, to free room for certain new TDLib properties also named `extra`.

### Fixed
- Some multi-line documentation comments in the generated API were truncated.

## [1.8.67] - 2026-08-27
### Changed
- Update to [TDLib v1.8.67](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.67).

## [1.8.66] - 2026-07-20
### Changed
- Update to [TDLib v1.8.66](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.66).

## [1.8.64.1] - 2026-06-02
### Changed
- Update to [TDLib v1.8.64.1](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.64.1).

## [1.8.63] - 2026-04-04
### Changed
- Update to [TDLib v1.8.63](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.63).

## [1.8.62.1] - 2026-04-02
### Added
- Abstractions for `IClient`, `IReceiver`, `ITdJsonClient`. There are now more options to customize the `TdJsonClient` behavior. Thanks to @bielu!

## [1.8.62] - 2026-03-06
### Changed
- Update to [TDLib v1.8.62](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.62).

## [1.8.61] - 2026-03-01
### Changed
- Update to [TDLib v1.8.61](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.61).

### Added
- New constructor for `TdClient` with configurable receive timeout. Thanks to @bielu!

## [1.8.60] - 2026-01-10
### Changed
- Update to [TDLib v1.8.60](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.60).

## [1.8.59] - 2025-12-29
### Changed
- Update to [TDLib v1.8.59](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.59).

## [1.8.58] - 2025-12-07
### Changed
- Update to [TDLib v1.8.58](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.58).

## [1.8.56.1] - 2025-11-16
### Changed
- Update to [TDLib v1.8.56.1](https://github.com/ForNeVeR/tdlib-versioned/releases/tag/tdlib%2Fv1.8.56.1).

## [1.8.45] - 2025-02-13
### Changed
- Update to [TDLib v1.8.45](https://github.com/tdlib/td/tree/721300bcb4d0f2114505712f4dc6350af1ce1a09).
## [1.8.29] - 2024-05-30
### Changed
- Update to [TDLib v1.8.29](https://github.com/tdlib/td/tree/fd3154b28727df9e66423d64168fab1202d8c849).

## [1.8.21] - 2023-11-26
### Changed
- Update to [TDLib v1.8.21](https://github.com/tdlib/td/tree/07c1d53a6d3cb1fad58d2822e55eef6d57363581).

## [1.8.12] - 2023-03-18
### Changed
- Update to [TDLib v1.8.12](https://github.com/tdlib/td/tree/70bee089d492437ce931aa78446d89af3da182fc).
- Multi-line comments from `.tl` descriptions are now preserved correctly in the XML documentation.

## [1.8.9.1] - 2023-01-18
### Changed
- **Breaking!** `ITdLibBindings`, `TdLibBindingsExtensions` and `TdLogLevel` were removed from `TDLib.Bindings` namespace. Find them in `TdLib.Bindings` (case-only change in the namespace).

### Added
- XML documentation files are now included in the NuGet packages.

## [1.8.9] - 2022-12-10
### Changed
- Update to [TDLib v1.8.9](https://github.com/tdlib/td/tree/29752073cf2fe586ecefe572d3821a8cf853fab5).

  **Notable breaking changes**:
  - [Authorization API has been changed](https://github.com/tdlib/td/issues/2155#issuecomment-1264474111).
- All the items in `TDLib.Bindings` namespace (the previously mentioned case-only issue) were marked as `Obsolete(error: true)`. Basic API compatibility is preserved, source compatibility is not.

### Fixed
- Array items are now deserialized to their actual types ([#146](https://github.com/egramtel/tdsharp/issues/146)).

## [1.8.1.1] - 2022-06-26
### Changed
- `ITdLibBindings`, `TdLibBindingsExtensions` and `TdLogLevel` were moved from `TDLib.Bindings` to `TdLib.Bindings` (case-only change in the namespace), since the old namespace was created in an error. A compatibility layer is created to keep the old types available.
- Upgraded the Newtonsoft.Json dependency to v13.0.1.

## [1.8.1] - 2022-04-10
### Changed
- Update bindings to [TDLib v1.8.1](https://github.com/tdlib/td/tree/1e1ab5d1b0e4811e6d9e1584a82da08448d0cada).

## [1.7.9] - 2021-12-04
### Changed
- Update bindings for [TDLib v1.7.9](https://github.com/tdlib/td/tree/8d7bda00a535d1eda684c3c8802e85d69c89a14a).

## [1.7.0.2] - 2021-11-20
### Added
- Extension methods to set logging parameters on `ITdLibBindings`.

## [1.7.0.1] - 2021-11-06
### Added
- `TdJsonClient.GlobalExecute` to execute a request on an automatically configured bindings instance.
- Ability to get autodetected bindings in the user code.

### Fixed
- [#90: TdClient.CloseAsync might be stuck](https://github.com/egramtel/tdsharp/issues/90) if the synchronization context's main thread is blocked.

## [1.7.0] - 2021-02-05
### Changed
- Update bindings for TDLib v1.7.

### Added
- Ability to provide custom native bindings (`ITdLibBindings`).

## [1.6.0] - 2020-02-21
### Changed
- New entry classes: `TdClient`, `TdJsonClient`.
- Update bindings for TDLib v1.6.

## [1.3.0] - 2018-09-08
### Changed
- Update bindings for TDLib v1.3.
-
### Fixed
- Use correct native library name on Linux.

## [1.2.1] - 2018-08-12
### Changed
- Root namespace change from `TD` to `TdLib`.
- Make generated API types nested inside of `TdApi`.

## [1.2.0] - 2018-04-06
### Changed
- Update bindings for TDLib v1.2.

## [1.0.0] - 2018-04-01

Initial release to support TDLib pre-1.2.

[1.0.0]: https://github.com/egramtel/tdsharp/releases/tag/v1.0.0
[1.2.0]: https://github.com/egramtel/tdsharp/compare/v1.0.0...v1.2.0
[1.2.1]: https://github.com/egramtel/tdsharp/compare/v1.2.0...v1.2.1
[1.3.0]: https://github.com/egramtel/tdsharp/compare/v1.2.1...v1.3.0
[1.6.0]: https://github.com/egramtel/tdsharp/compare/v1.3.0...v1.6.0
[1.7.0]: https://github.com/egramtel/tdsharp/compare/v1.6.0...v1.7.0
[1.7.0.1]: https://github.com/egramtel/tdsharp/compare/v1.7.0...v1.7.0.1
[1.7.0.2]: https://github.com/egramtel/tdsharp/compare/v1.7.0.1...v1.7.0.2
[1.7.9]: https://github.com/egramtel/tdsharp/compare/v1.7.0.2...v1.7.9
[1.8.1]: https://github.com/egramtel/tdsharp/compare/v1.7.9...v1.8.1
[1.8.1.1]: https://github.com/egramtel/tdsharp/compare/v1.8.1...v1.8.1.1
[1.8.9]: https://github.com/egramtel/tdsharp/compare/v1.8.1.1...v1.8.9
[1.8.9.1]: https://github.com/egramtel/tdsharp/compare/v1.8.9...v1.8.9.1
[1.8.12]: https://github.com/egramtel/tdsharp/compare/v1.8.9.1...v1.8.12
[1.8.21]: https://github.com/egramtel/tdsharp/compare/v1.8.12...v1.8.21
[1.8.29]: https://github.com/egramtel/tdsharp/compare/v1.8.21...v1.8.29
[1.8.45]: https://github.com/egramtel/tdsharp/compare/v1.8.29...v1.8.45
[1.8.56.1]: https://github.com/egramtel/tdsharp/compare/v1.8.45...v1.8.56.1
[1.8.58]: https://github.com/egramtel/tdsharp/compare/v1.8.56.1...v1.8.58
[1.8.59]: https://github.com/egramtel/tdsharp/compare/v1.8.58...v1.8.59
[1.8.60]: https://github.com/egramtel/tdsharp/compare/v1.8.59...v1.8.60
[1.8.61]: https://github.com/egramtel/tdsharp/compare/v1.8.60...v1.8.61
[1.8.62]: https://github.com/egramtel/tdsharp/compare/v1.8.61...v1.8.62
[1.8.62.1]: https://github.com/egramtel/tdsharp/compare/v1.8.62...v1.8.62.1
[1.8.63]: https://github.com/egramtel/tdsharp/compare/v1.8.62.1...v1.8.63
[1.8.64.1]: https://github.com/egramtel/tdsharp/compare/v1.8.63...v1.8.64.1
[1.8.66]: https://github.com/egramtel/tdsharp/compare/v1.8.64.1...v1.8.66
[1.8.67]: https://github.com/egramtel/tdsharp/compare/v1.8.66...v1.8.67
[1.8.69]: https://github.com/egramtel/tdsharp/compare/v1.8.67...v1.8.69
[1.8.70]: https://github.com/egramtel/tdsharp/compare/v1.8.69...v1.8.70
[1.8.71]: https://github.com/egramtel/tdsharp/compare/v1.8.70...v1.8.71
[1.8.72]: https://github.com/egramtel/tdsharp/compare/v1.8.71...v1.8.72
[Unreleased]: https://github.com/egramtel/tdsharp/compare/v1.8.72...HEAD
