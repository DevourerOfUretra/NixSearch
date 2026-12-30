# Nix Search

A Noctalia v5.8.0 plugin that searches nixpkgs packages from the launcher.

![Nix Search in the launcher](screenshots/search.png)

## Requirements

- `nix`
- `jq`
- `bash` and `flock`

## Installation

```fish
noctalia msg plugins source add devourer-nix-search git https://github.com/DevourerOfUretra/NixSearch
noctalia msg plugins enable devourerofuretra/nix-search
```

## Usage

Type `/nix vim` in the launcher. The first query starts building the package index in the background — if "Building index…" appears, repeat the query a bit later. Press Enter on a result to copy the package name to the clipboard.

The index and build log are stored in `noctalia.pluginDataDir()`.
