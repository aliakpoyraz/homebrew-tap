cask "lithe" do
  version "1.0.0"
  sha256 "df80f0e9b2e119278d8a2ca58d02d3a19ac84a1af50ede20b30b5e8eb820ab7d"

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
end
