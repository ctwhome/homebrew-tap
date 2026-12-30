cask "notidian" do
  version "0.51.0"
  sha256 "eb249ba54c7cca896fce433600d2fdda3facadb37e29352d944ec3aef28cdcc6"

  url "https://downloads.notidian.com/releases/v#{version}/Notidian-#{version}-macos-arm64.dmg"
  name "Notidian"
  desc "Local-first notes, drawing and text on an infinite canvas"
  homepage "https://notidian.com/"

  livecheck do
    url "https://downloads.notidian.com/releases/app-mac-latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Notidian.app"

  zap trash: [
    "~/Library/Application Support/com.ctwhome.notidian",
    "~/Library/Caches/com.ctwhome.notidian",
    "~/Library/HTTPStorages/com.ctwhome.notidian",
    "~/Library/Preferences/com.ctwhome.notidian.plist",
    "~/Library/Saved Application State/com.ctwhome.notidian.savedState",
  ]
end
