# Generated from app/src-tauri/homebrew/harrier.rb.in in arnold-c/Harrier
# by .github/workflows/release.yml, which fills in the version, checksum
# and repository. Edit the template, not the tap's copy.
cask "harrier" do
  version "0.2.2"
  sha256 "af1bc7d017f128711dfd9a0a8ef873e6006bfa57287dc5cd80f348be2c9d76ad"

  url "https://github.com/arnold-c/Harrier/releases/download/v#{version}/Harrier-#{version}-universal.dmg"
  name "Harrier"
  desc "Training log for endurance and strength"
  homepage "https://harrier.callumarnold.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Harrier.app"

  # The first path is the default library: --zap deletes the user's
  # activities along with the app's own files. A library moved elsewhere
  # (Settings > Library) is left alone.
  zap trash: [
    "~/Library/Application Support/Harrier",
    "~/Library/Application Support/io.github.arnold-c.harrier",
    "~/Library/Caches/io.github.arnold-c.harrier",
    "~/Library/HTTPStorages/io.github.arnold-c.harrier",
    "~/Library/Preferences/io.github.arnold-c.harrier.plist",
    "~/Library/Saved Application State/io.github.arnold-c.harrier.savedState",
    "~/Library/WebKit/io.github.arnold-c.harrier",
  ]

  # Drop these once releases are signed and notarised.
  caveats <<~EOS
    Harrier is not notarised by Apple yet. The first time you open it,
    macOS blocks it: open System Settings → Privacy & Security and click
    Open Anyway.
  EOS
end
