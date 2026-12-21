# Generated from packaging/homebrew/macro-tracker-server.rb.in in
# arnold-c/macrotracker by .github/workflows/release.yml, which fills in
# the version, checksums and repository. Edit the template.
class MacroTrackerServer < Formula
  desc "Self-hosted food, macro and weight tracker server"
  homepage "https://github.com/arnold-c/macrotracker"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-darwin-arm64.tar.gz"
      sha256 "747129c8eca833f97db9b2ad96ef022d1cde5d3bd002dcb13b9b04feb1feb868"
    end
    on_intel do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-darwin-x64.tar.gz"
      sha256 "71943cf1d1638f7c22e2ca244fab097947b58799c982328b864b4bf444d65c82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-linux-arm64.tar.gz"
      sha256 "3438af78e2a9f576213013165e74a278e2b0707ed935ea63d3e8c88bd5c4c63e"
    end
    on_intel do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-linux-x64.tar.gz"
      sha256 "a8e5cc6215a29878db7ffee99dc82cb1ce96b65568e9a9c191d2bc32acad84dd"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "tracker-server", "tracker-import"
    # Loads the settings file, then runs the server (or a maintenance
    # command such as `backup`) from the data directory.
    (bin/"macro-tracker-server").write <<~SH
      #!/bin/sh
      set -eu
      config="${MACRO_TRACKER_CONFIG:-#{etc}/macro-tracker/server.env}"
      if [ ! -r "$config" ]; then
        echo "macro-tracker-server: cannot read $config" >&2
        exit 1
      fi
      set -a
      . "$config"
      set +a
      mkdir -p "#{var}/macro-tracker"
      cd "#{var}/macro-tracker"
      exec "#{opt_bin}/tracker-server" "$@"
    SH
    chmod 0755, bin/"macro-tracker-server"
  end

  def post_install
    (var/"macro-tracker").mkpath
    (var/"log").mkpath
    config = etc/"macro-tracker/server.env"
    return if config.exist?

    config.dirname.mkpath
    config.write <<~EOS
      # Macro Tracker server settings: one KEY=value per line.
      # After editing: brew services restart macro-tracker-server
      # All settings: https://github.com/arnold-c/macrotracker (install guide)

      TRACKER_DATABASE=#{var}/macro-tracker/tracker.sqlite
      TRACKER_LISTEN=127.0.0.1:3000

      # Required: the exact HTTPS address you will open, e.g. the one
      # `tailscale serve --bg 3000` prints.
      # TRACKER_AUTH_ORIGIN=https://your-mac.your-tailnet.ts.net

      # First launch only: the administrator account, with a temporary
      # password of 12 or more characters. Remove after signing in.
      # TRACKER_BOOTSTRAP_USERNAME=admin
      # TRACKER_BOOTSTRAP_PASSWORD=change-me-on-first-login

      # Optional: keeps AI keys and Tandoor tokens across restarts.
      # Generate with: openssl rand -hex 32
      # TRACKER_AI_VAULT_KEY=
    EOS
    config.chmod 0600
  end

  def caveats
    <<~EOS
      Edit #{etc}/macro-tracker/server.env: set TRACKER_AUTH_ORIGIN and,
      for the first launch, TRACKER_BOOTSTRAP_USERNAME and
      TRACKER_BOOTSTRAP_PASSWORD. Then start the server:
        brew services start macro-tracker-server

      It listens on 127.0.0.1:3000. Put HTTPS in front of it, for example:
        tailscale serve --bg 3000

      Data: #{var}/macro-tracker
      Log:  #{var}/log/macro-tracker-server.log
      Food catalogue: tracker-import catalogue (see the install guide).
    EOS
  end

  service do
    run opt_bin/"macro-tracker-server"
    keep_alive true
    working_dir var/"macro-tracker"
    log_path var/"log/macro-tracker-server.log"
    error_log_path var/"log/macro-tracker-server.log"
  end

  test do
    assert_match "usage: tracker-import", shell_output("#{bin}/tracker-import 2>&1", 1)
  end
end
