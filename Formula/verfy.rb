# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.82.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.82.0/verfy-macos-arm64.tar.gz"
      sha256 "e89cc824b8f8e5bc108baefd1688509cb1997dc184c3724edbb06d937f3dacba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.82.0/verfy-linux-x64.tar.gz"
      sha256 "a076ffee47de6002bc7af21fa8f10fc420839f47667364dd9bd70a07f950459e"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.82.0/verfy-linux-arm64.tar.gz"
      sha256 "dee977580b2f219ea0c5541c1db5f3741bd352f0f0d6fb4e0590feb073f19f97"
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
