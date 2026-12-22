# Generated from packaging/homebrew/macro-tracker.rb.in in
# arnold-c/macrotracker by .github/workflows/release.yml, which fills in
# the version, checksum and repository. Edit the template.
cask "macro-tracker" do
  version "0.1.4"
  sha256 "10362ca492d4e2b7ab79e32fc0aa8f35a30633a0ccbdc5eab5a031bc38e1bff1"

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
