cask "headroom" do
  version "1.0.0"
  sha256 "8e66a358336e53989926863d6ca2419846b9e114ff9bc6ff7e391d7dc3fb1ccd"

  url "https://github.com/michelepastorello/headroom/releases/download/v#{version}/Headroom-#{version}.zip"
  name "Headroom"
  desc "Menu-bar gauge for AI coding limits (Codex & Claude Code)"
  homepage "https://headroom.michelepastorello.ai"

  depends_on macos: ">= :sonoma"

  app "Headroom.app"

  caveats <<~EOS
    Headroom is currently ad-hoc signed (not notarized).
    On first launch: right-click Headroom.app → Open → Open.
  EOS

  zap trash: [
    "~/Library/Preferences/app.headroom.mac.plist",
  ]
end
