# vfox-moonbit

English | [日本語](README.ja.md)

This plugin makes the [MoonBit](https://www.moonbitlang.com/) toolchain available through mise (traditional vfox backend).

## Install

<!-- BEGIN GENERATED VERSIONS: maintained by scripts/update_latest.ts; do not edit -->
MoonBit 1.0.0 is available as a prerelease, `1.0.0-rc3+59b6157b9`. Install it by its exact version:

```shell
mise install 'vfox:maya0513/vfox-moonbit@1.0.0-rc3+59b6157b9'
```

The latest stable release is `0.10.22+124d61d05`, installed as `latest`:
<!-- END GENERATED VERSIONS -->

```shell
mise use 'vfox:maya0513/vfox-moonbit@latest'
moon version
```

Or declare the tool in the project's `mise.toml` and install from there:

```toml
[tools]
"vfox:maya0513/vfox-moonbit" = "latest"
```

```shell
mise install
moon version
```

Every catalogued version installs by its exact version, so a project can pin a specific release in `mise.toml` instead of `latest`.

CI runs the latest stable mise.

## Supported hosts

- Linux x86_64 (glibc)
- Linux arm64 (glibc)
- macOS arm64 (Apple Silicon)
- Windows x86_64

macOS Intel, Windows ARM64, 32-bit systems, and musl/Alpine Linux are not supported. NixOS works on a best-effort basis when the official glibc-linked ELF files can run, for example through `nix-ld`.

## Native builds

The `native` target does not produce machine code by itself: `moon` translates MoonBit code to C and links it with a C toolchain installed on the host, and native targets may require further platform-specific tools and libraries, which this plugin does not manage. Set up a complete system C toolchain so native builds work:

- The C compiler (`cc`) and the archiver (`ar`) must come from the same installation. `moon` looks for `ar` next to `cc`, not on `PATH`.
- On Ubuntu and other Debian-based systems, install the distribution's build tools:

  ```shell
  sudo apt install build-essential
  ```

- A C compiler installed through a version manager (for example, a conda package under mise) may not provide this layout: its `ar` can be missing or carry a target prefix. When `cc` resolves to such a compiler, native builds fail even though the other targets work. Install the C toolchain with the operating system's package manager and leave the remaining tools to version managers.

## Environment variables

| Variable | Behavior |
| --- | --- |
| `PATH` | Prepends the selected installation's `shims` and `bin` directories. |
| `MOON_TOOLCHAIN_ROOT` | Points to the immutable selected toolchain and core. |
| `MOON_HOME` | Mutable state managed by the caller; the plugin does not export it. |

The current `moon-lsp` and `moon-ide` binaries also consult `MOON_HOME` to locate core, so compatibility shims override it only within those processes. Core bundling also uses an isolated temporary value. Credentials, the package index, and caches remain in the normal `MOON_HOME` (usually `~/.moon`) and persist across toolchain updates.

## Updates

New MoonBit releases become available through this plugin after automated checks confirm they are complete and consistent across all supported platforms. The check runs once a day, so a new upstream release normally appears within about a day plus CI time.

Refresh the mise cache if the latest release is unavailable:

```shell
mise cache clear
```

## License

The code in this repository is licensed under the MIT License. MoonBit itself is downloaded directly from the official distribution source and is not covered by this repository's license. Third-party code is listed in [THIRD_PARTY_NOTICES](THIRD_PARTY_NOTICES).
