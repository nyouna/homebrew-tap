# nyouna/homebrew-tap

A personal [Homebrew](https://brew.sh) tap for casks that are not (yet) available in the official `homebrew/cask` repository.

## Usage

```sh
brew tap nyouna/tap
brew install --cask nyouna/tap/opentabletdriver
```

## Casks

| Cask | Description | Notes |
| --- | --- | --- |
| `opentabletdriver` | [OpenTabletDriver](https://opentabletdriver.net/), a cross-platform graphics tablet driver | Not notarized by Apple: after the first launch attempt, allow it in System Settings > Privacy & Security > Open Anyway. It also needs two permissions in Privacy & Security: Input Monitoring, and System & App Protection Override (macOS 27.3 and later; called Device Control and Data Access on 27.0 to 27.2, and Accessibility on macOS 26 and earlier). The second one gives the app full control of your Mac and access to your data, so only allow it if you trust OpenTabletDriver. |

Earlier casks (`bing-wallpaper`, and `utm` pinned to 5.0.8) were removed once the official `homebrew/cask` versions covered them.

## Updating

```sh
brew update
brew upgrade --cask nyouna/tap/opentabletdriver
```
