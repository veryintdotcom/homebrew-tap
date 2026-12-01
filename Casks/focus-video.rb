cask "focus-video" do
  version "2.2.0"
  sha256 "ad303751af75ac4a7b74502e0b6acad79558a71323d86eb5997cfc34b982fc2c"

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
