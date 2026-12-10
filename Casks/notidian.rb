cask "notidian" do
  version "1.0.1"
  sha256 "d631c1ec68759e125355cc657879749bc5925aa8f9a5904231c119ab540377b9"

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
