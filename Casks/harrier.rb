# Generated from app/src-tauri/homebrew/harrier.rb.in in arnold-c/Harrier
# by .github/workflows/release.yml, which fills in the version, checksum
# and repository. Edit the template, not the tap's copy.
cask "harrier" do
  version "0.5.0"
  sha256 "58dfd7a201d4f41670c59dc86d4fe9e829af3709c92c3543cf842f5abaec7733"

  url "https://github.com/arnold-c/Harrier/releases/download/v#{version}/Harrier-#{version}-universal.dmg"
  name "Harrier"
  desc "Training log for endurance and strength"
  homepage "https://harrier.callumarnold.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # A bare symbol means this version or later; Homebrew deprecated the
  # ">= :monterey" string form.
  depends_on macos: :monterey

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
