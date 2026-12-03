# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.46.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.46.0/verfy-macos-arm64.tar.gz"
      sha256 "5401f04b71de2c2fd090783012155adea444449cfe6c87c68a9934c117304571"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.46.0/verfy-linux-x64.tar.gz"
      sha256 "c7e9062b344044a11299cbefce7e886d2c00979c589041666a56c47fe3786167"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.46.0/verfy-linux-arm64.tar.gz"
      sha256 "14ebf35c16218edac4cee79186d6c656740cd53f6501b3811b051cd51a646fce"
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
