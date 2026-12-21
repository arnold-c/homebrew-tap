# Generated from packaging/homebrew/macro-tracker.rb.in in
# arnold-c/macrotracker by .github/workflows/release.yml, which fills in
# the version, checksum and repository. Edit the template.
cask "macro-tracker" do
  version "0.1.1"
  sha256 "3a165f4d02cb7489f4c2cbf28cc6d7fcb238cf0d2a593fe9c8d267587f3729e6"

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
