# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.38.0/verfy-macos-arm64.tar.gz"
      sha256 "40a208f467699048ae5ca82c5bf30b346ec687a1a664faaedfb7785a66eb3ae0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.38.0/verfy-linux-x64.tar.gz"
      sha256 "5beaf797069c4ff2d31fdebc3a9251e0a83013966b8d2cc129fb46f3e2c4acb4"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.38.0/verfy-linux-arm64.tar.gz"
      sha256 "0984417d3067d95dd1c56fb2d7d599dc9334b3b4bd670da5d67b2eeacf87c9f6"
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
