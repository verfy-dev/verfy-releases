# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.35.0/verfy-macos-arm64.tar.gz"
      sha256 "3864f6471df7b5d2a15646c1c0cac4dd0809aa039df7e1db2987ba1ec770604f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.35.0/verfy-linux-x64.tar.gz"
      sha256 "fab734a3548cd26e8c4d3544ae4f1c1e1f576b25b22485e1cd4269e9d5b39722"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.35.0/verfy-linux-arm64.tar.gz"
      sha256 "34ddd01ebafdfef6d108802674a5d139ee76f0ad163b2e68982c0a08ff527916"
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
