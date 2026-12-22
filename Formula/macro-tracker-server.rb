# Generated from packaging/homebrew/macro-tracker-server.rb.in in
# arnold-c/macrotracker by .github/workflows/release.yml, which fills in
# the version, checksums and repository. Edit the template.
class MacroTrackerServer < Formula
  desc "Self-hosted food, macro and weight tracker server"
  homepage "https://github.com/arnold-c/macrotracker"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-darwin-arm64.tar.gz"
      sha256 "d97f73f9319d27479c39e69c880ceee9c7ada6c6bb7c8c65c78699ca59e80df9"
    end
    on_intel do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-darwin-x64.tar.gz"
      sha256 "88e7126bde02db38159740c9472eec175fad3fa0c7b74eb6add8bbe7e284f1c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-linux-arm64.tar.gz"
      sha256 "b160f339c52c9581be851abc436fab4dfc12b8e7f3929348ea3415d5b9d47d80"
    end
    on_intel do
      url "https://github.com/arnold-c/macrotracker/releases/download/v#{version}/macro-tracker-server-#{version}-linux-x64.tar.gz"
      sha256 "2cce8103bbb5ed973abcdd5bd111e0bf89186ef23bf45729143285f4e0357707"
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
