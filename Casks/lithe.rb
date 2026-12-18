cask "lithe" do
  version "1.0.0"
  sha256 "73904ad5ba3d030ae8340ec181260644565dc732e61489eb01a234183575d79a"

  url "https://github.com/aliakpoyraz/lithe/releases/download/v#{version}/Lithe-#{version}.zip"
  name "Lithe"
  desc "Menu bar app for displays, brightness, sound, power, upkeep and blocked sites"
  homepage "https://lithe.aliakpoyraz.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Lithe.app"

  uninstall quit: "com.aliakpoyraz.lithe"

  zap trash: [
    "~/Library/Application Support/Lithe",
    "~/Library/Caches/com.aliakpoyraz.lithe",
    "~/Library/HTTPStorages/com.aliakpoyraz.lithe",
    "~/Library/Preferences/com.aliakpoyraz.lithe.plist",
  ]

  caveats <<~EOS
    The first time you open Lithe, macOS may ask you to confirm:
    System Settings → Privacy & Security → Open Anyway. You only do this once.
  EOS
end
