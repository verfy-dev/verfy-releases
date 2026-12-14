# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.67.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.67.0/verfy-macos-arm64.tar.gz"
      sha256 "59064dab3ef186d23ef791cf0581bc8c8f82be855c848fb5e7a91a02126a3502"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.67.0/verfy-linux-x64.tar.gz"
      sha256 "f0723779df803c695d782d5106a837f35168327fb43a1d235cf86dea01c8e852"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.67.0/verfy-linux-arm64.tar.gz"
      sha256 "26cf025c2a652cf6233a305720285ae04d3f90d0c0de695a84c5ae668dc5112f"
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
