class Prozen < Formula
  desc "Keystroke-level live prose previewer and collaboration tool for Quarto HTML"
  homepage "https://prozen-docs.callumarnold.com"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.0/prozen-darwin-arm64.tar.gz"
      sha256 "ca650135750bd3baf09b1d46198eb401f21d9e690e5c4e1fecb501c88025e228"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.0/prozen-darwin-x64.tar.gz"
      sha256 "650107daa7a67463de2a79024ef3b27f1918b0370a15e1bdd11beb6cfcf382f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.0/prozen-linux-arm64.tar.gz"
      sha256 "a5a286d2c819415e2fa55982ac424e486fd64609e95b726858419ad24ca63c57"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.0/prozen-linux-x64.tar.gz"
      sha256 "a489bd8e3720cb7e64544f850dbf5874bffc7731674a41e5bb922f1f35c97b3a"
    end
  end

  def install
    bin.install "prozen"
    generate_completions_from_executable(bin/"prozen", "completion")
  end

  def caveats
    <<~EOS
      Prozen requires Quarto on PATH for Pass-1 renders and re-syncs.
      Install Quarto on macOS with:
        brew install --cask quarto
      Or download from https://quarto.org/docs/get-started/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prozen --version")
    assert_match "Usage:", shell_output("#{bin}/prozen --help")
  end
end
