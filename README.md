# Nixpkgs Search

A Noctalia v5.8.0 plugin that searches nixpkgs packages from the launcher.

![Nixpkgs Search in the launcher](screenshots/search.png)

## Requirements

- Noctalia v5.8.0 (plugin API 63)
- Nix with flakes enabled and `nixpkgs` available to `nix search nixpkgs`
- `awk`, `bash`, `cat`, `flock` (util-linux), `head`, `jq`, `mkdir`, `mv`, `readlink`, and `sort` on `PATH`
- `git` (Noctalia uses it to fetch git sources)

On NixOS, install `jq` with `nix profile install nixpkgs#jq` or add `pkgs.jq` to `environment.systemPackages`.

## Installation

```fish
noctalia msg plugins source add devourer-nixpkgs-search git https://github.com/DevourerOfUretra/NixSearch
noctalia msg plugins enable devourerofuretra/nixpkgs-search
```

You can also add the repository URL as a git source in **Settings → Plugins**, then enable **Nixpkgs Search**.

## Usage

Type `/nixpkgs vim` in the launcher. The first query starts building the package index in the background (it needs network access and may take a few minutes) — if "Building index, try your query again a bit later" appears, repeat the query later. Press Enter on a result to copy the package name to the clipboard.

The index, system marker, lock file, and build log are stored in `noctalia.pluginDataDir()`.

## License

MIT — see [LICENSE](LICENSE).
