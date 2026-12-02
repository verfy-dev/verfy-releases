# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.42.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.42.0/verfy-macos-arm64.tar.gz"
      sha256 "4bd3b2133024a2c1fdfda533cf711bbeb3644c2ffc69aa793487e435b417d3c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.42.0/verfy-linux-x64.tar.gz"
      sha256 "ee07dc413c49433cc8dda22319158eef2314e40623dea914ef2ef6b0b5556a27"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.42.0/verfy-linux-arm64.tar.gz"
      sha256 "54abfd9c11eeca341fc7ccd4cc0c4bbadb3b1366d82893d9e609a076b1a693fa"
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
