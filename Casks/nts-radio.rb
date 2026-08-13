cask "nts-radio" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/McBrideMusings/nts-desktop/releases/download/v#{version}/NTS-Radio.dmg"
  name "NTS Radio"
  desc "Menu-bar app for streaming NTS Radio's live channels and Infinite Mixtapes"
  homepage "https://github.com/McBrideMusings/nts-desktop"

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "NTS Radio.app"

  zap trash: [
    "~/Library/Caches/live.nts.desktop",
    "~/Library/Preferences/live.nts.desktop.plist",
    "~/Library/Saved Application State/live.nts.desktop.savedState",
  ]
end
