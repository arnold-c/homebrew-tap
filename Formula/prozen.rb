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
      sha256 "a1b8da6e74a0104d1d1e8a1c2148c52f8e0411470fa327f8e12829d430cbe0f1"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-darwin-x64.tar.gz"
      sha256 "965332348cc4ed201e016d93202658b1797a6fb3c0ea041ea3d21b23ea6d86ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-linux-arm64.tar.gz"
      sha256 "6a990b35b1ab1d844747b0cbe210907b7d75506476debc8985945a3f5195f5ac"
    end

    on_intel do
      url "https://github.com/arnold-c/prozen/releases/download/v0.1.2/prozen-linux-x64.tar.gz"
      sha256 "780daac4d30a5bc9cb058f105319f83fcdb44307ae1db02ab2fe4433bb71d87a"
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
