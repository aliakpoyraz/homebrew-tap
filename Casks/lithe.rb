cask "lithe" do
  version "1.0.1"
  sha256 "eea97bebaacc74ae5738f850d7287f38555410f1914b2bfe2da4bbb697f66ad9"

  url "https://github.com/aliakpoyraz/lithe/releases/download/v#{version}/Lithe-#{version}.zip"
  name "Lithe"
  desc "Menu bar app for displays, brightness, sound, power, upkeep and blocked sites"
  homepage "https://lithe.aliakpoyraz.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
end
