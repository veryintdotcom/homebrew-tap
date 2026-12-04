cask "focus-video" do
  version "2.3.3"
  sha256 "db909b4fdf587732c3b39b937616772208b6fe74e7cc0d623866a14f9e6a8de5"

  url "https://updates.use-focus.com/macos/Focus-Free_#{version}_universal.dmg"
  name "Focus"
  desc "Offline video player, local folder/SD browser, and lossless multi-cut editor"
  homepage "https://use-focus.com/"

  livecheck do
    url "https://updates.use-focus.com/focus/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: "focus"
  depends_on macos: :sonoma

  app "Focus.app"

  zap trash: [
    "~/Library/Application Support/com.use-focus.focus",
    "~/Library/Caches/com.use-focus.focus",
    "~/Library/Logs/com.use-focus.focus",
    "~/Library/Preferences/com.use-focus.focus.plist",
    "~/Library/Saved Application State/com.use-focus.focus.savedState",
  ]
end
