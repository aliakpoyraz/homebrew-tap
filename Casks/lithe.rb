cask "lithe" do
  version "1.3.0"
  sha256 "ded2aa88cf76c125ccd682162601f59221d5156543fd974c16cb37511f21c50a"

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
