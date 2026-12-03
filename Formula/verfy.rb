# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.47.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.47.0/verfy-macos-arm64.tar.gz"
      sha256 "457b9f8df06c5c6eb051e72b9492886c336355da488f0af6290767b9f608227c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.47.0/verfy-linux-x64.tar.gz"
      sha256 "4874cea9e6ae16c504d3e838800531fd10c75f86c8799d27579314402523a3da"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.47.0/verfy-linux-arm64.tar.gz"
      sha256 "9b346371aba9b8a56ebf710cae1eed22abb659dc7313c4374c9a16134a4cdf68"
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
