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
| `opentabletdriver-patched` | Unofficial build of OpenTabletDriver 0.6.8.1 that can also use the F13 to F19 keys in bindings on macOS ([source](https://github.com/nyouna/OpenTabletDriver/releases/tag/v0.6.8.1.1), [proposed upstream](https://github.com/OpenTabletDriver/OpenTabletDriver/pull/5416)) | Replaces `opentabletdriver`: uninstall that one first, your settings are kept. The same permissions are needed, and have to be given again. This cask will be removed once an official release contains the change. |

Earlier casks (`bing-wallpaper`, and `utm` pinned to 5.0.8) were removed once the official `homebrew/cask` versions covered them.

## Updating

```sh
brew update
brew upgrade --cask nyouna/tap/opentabletdriver
```
