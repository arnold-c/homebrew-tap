# Generated from apps/tauri/homebrew/macro-tracker.rb.in in
# arnold-c/macrotracker by .github/workflows/release-macos.yml, which
# fills in the version, checksum and repository. Edit the template.
cask "macro-tracker" do
  version "0.1.0"
  sha256 "54ce214f3a49a2f21df320199ee43131e3b5bad4a2652b1c8e4d5cdc62142c14"

  url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-#{version}-universal.dmg"
  name "Macro Tracker"
  desc "Self-hosted food, macro and weight tracker"
  homepage "https://github.com/arnold-c/macrotracker"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Macro Tracker.app"

  zap trash: [
    "~/Library/Application Support/io.github.arnoldc.macrotracker",
    "~/Library/Caches/io.github.arnoldc.macrotracker",
    "~/Library/WebKit/io.github.arnoldc.macrotracker",
  ]

  caveats <<~EOS
    Macro Tracker is not notarized by Apple. The first time you open it,
    macOS blocks it: open System Settings → Privacy & Security and click
    Open Anyway.
  EOS
end
