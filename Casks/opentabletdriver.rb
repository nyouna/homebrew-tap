cask "opentabletdriver" do
  arch arm: "arm64", intel: "x64"

  version "0.6.8.1"
  sha256 arm:   "bbd3957ba5a8809e377cda0b746c9a0578d382970375a8ee3f51db68f7b2e328",
         intel: "c8a90bd5627f3e1f7360d553484897f006416b3fc84674ef9c2cddfb1b941305"

  url "https://github.com/OpenTabletDriver/OpenTabletDriver/releases/download/v#{version}/OpenTabletDriver-#{version}_osx-#{arch}.tar.gz"
  name "OpenTabletDriver"
  desc "Cross-platform graphics tablet driver"
  homepage "https://opentabletdriver.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "OpenTabletDriver.app"

  uninstall quit: "net.opentabletdriver"

  zap trash: [
    "~/Library/Application Support/OpenTabletDriver",
    "~/Library/Caches/OpenTabletDriver",
    "~/Library/Preferences/net.opentabletdriver.plist",
    "~/Library/Saved Application State/net.opentabletdriver.savedState",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple, so macOS blocks its first launch.
    Open it once, then allow it in:
      System Settings > Privacy & Security > Open Anyway

    It also needs two permissions in System Settings > Privacy & Security:
      Input Monitoring
      System & App Protection Override (macOS 27.3 and later)
        Called "Device Control and Data Access" on macOS 27.0 to 27.2,
        and "Accessibility" on macOS 26 and earlier.

    The second one gives the app full control of your Mac and access to your
    data, so only allow it if you trust OpenTabletDriver.
  EOS
end
