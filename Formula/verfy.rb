# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.83.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.83.0/verfy-macos-arm64.tar.gz"
      sha256 "85781c27733482061670450d72df046ef9c96f198dad6877e2ac5d421a15ba8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.83.0/verfy-linux-x64.tar.gz"
      sha256 "bcf207bbe1caa1b5cbb373be0e4488fee316d3681da8d551be8b3ba60a528211"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.83.0/verfy-linux-arm64.tar.gz"
      sha256 "a70a1807cd8f38bd81a9333a7b252366e687329c89913fc91b1beda661415fe2"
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
