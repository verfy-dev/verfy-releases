# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.34.0/verfy-macos-arm64.tar.gz"
      sha256 "a0b3857c0b1e5ed9d750aa2bfdb9e71349f634e4ca13f0a8d6dc684f48baa645"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.34.0/verfy-linux-x64.tar.gz"
      sha256 "a312e22e46409be1c77d7ee2a40d3ac23eee820be09a5c148354561214248ed5"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.34.0/verfy-linux-arm64.tar.gz"
      sha256 "b2c0b92cab382aeff16f8d52d709453f80e3d5fb4da92cf50f55fe5790e810a7"
    end
  end

  def install
    # the standalone build: the verfy program with the Python it carries, kept together
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"verfy"
  end

  test do
    assert_equal "verfy #{version}", shell_output("#{bin}/verfy --version").strip
    assert_match "chain verified", shell_output("VERFY_HOME=#{testpath}/home #{bin}/verfy demo")
  end
end
