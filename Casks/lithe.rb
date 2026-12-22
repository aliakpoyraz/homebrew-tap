cask "lithe" do
  version "1.2.0"
  sha256 "c9e3f287a7255c173931705b91fdade6547839fca4d6f876ef9b03bde60e8a21"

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
