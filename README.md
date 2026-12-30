# Nix Search

A Noctalia v5.8.0 plugin that searches nixpkgs packages from the launcher.

![Nix Search in the launcher](screenshots/search.png)

## Requirements

- Noctalia v5.8.0 (plugin API 24+)
- Nix with flakes enabled and `nixpkgs` available to `nix search nixpkgs`
- `jq`, `bash`, and `flock` (util-linux)
- `git` (Noctalia uses it to fetch git sources)

On NixOS, install `jq` with `nix profile install nixpkgs#jq` or add `pkgs.jq` to `environment.systemPackages`.

## Installation

```fish
noctalia msg plugins source add devourer-nix-search git https://github.com/DevourerOfUretra/NixSearch
noctalia msg plugins enable devourerofuretra/nix-search
```

You can also add the repository URL as a git source in **Settings → Plugins**, then enable **Nix Search**.

## Usage

Type `/nix vim` in the launcher. The first query starts building the package index in the background (it needs network access and may take a few minutes) — if "Building index…" appears, repeat the query a bit later. Press Enter on a result to copy the package name to the clipboard.

The index and build log are stored in `noctalia.pluginDataDir()`.

## License

MIT — see [LICENSE](LICENSE).
