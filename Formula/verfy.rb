# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.79.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.79.0/verfy-macos-arm64.tar.gz"
      sha256 "0d52db736d2ebc43603dc56a492ea91773059703e43542ecae1c9a9cf32ff789"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.79.0/verfy-linux-x64.tar.gz"
      sha256 "9acb10e2bfeddda343fce9042b1a2773a9220c9050a55116b1d106fc418644ab"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.79.0/verfy-linux-arm64.tar.gz"
      sha256 "8c989daa1235e89b2f27144f3b9784431de2adf130517a2fbd1fb08affd7a843"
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
