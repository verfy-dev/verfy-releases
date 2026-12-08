# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.57.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.57.0/verfy-macos-arm64.tar.gz"
      sha256 "435017b8139ae285a7c9baf2910f569a726bb9a55f66aa069cfe95595ceaa04c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.57.0/verfy-linux-x64.tar.gz"
      sha256 "9d12f50587d0a4cbdb6f4f36aa8f893b8bd00f1692910b6a515865a17d9b027f"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.57.0/verfy-linux-arm64.tar.gz"
      sha256 "e06d01ec1c3bb5d4395692a3872516667a95ed1784ae0603116d64e48fc38884"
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
