class Prozen < Formula
  desc "Keystroke-level live prose previewer and collaboration tool for Quarto HTML"
  homepage "https://prozen-docs.callumarnold.com"
  version "0.1.2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-darwin-arm64.tar.gz"
      sha256 "ff9931c4de9bcbabf366170140bc320852ef78acf13bcd3e3353930e0e3126a5"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-darwin-x64.tar.gz"
      sha256 "b9db8532ce8593dcab5405d03dba48e1ee3761784a0599793af65ce3a6c9686c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-linux-arm64.tar.gz"
      sha256 "71eaf397e4a3c73fb490d1b7dc3ad16435cd3d3835d660a4b5e19f6f4b0f3af2"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-linux-x64.tar.gz"
      sha256 "1948f5d1d0b9c51527ed7848f6befa59646e8ae5c347727c8f76c013def45ffd"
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
