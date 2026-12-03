# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.44.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.44.0/verfy-macos-arm64.tar.gz"
      sha256 "68dd1c63347f1d763c2aedd59366ee5c6c43828db1edd376cfeaf5b57836286c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.44.0/verfy-linux-x64.tar.gz"
      sha256 "198d86fe4559ccc1cb171c35c69bef62983128aeefb4d2dcc984508cb039e6a7"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.44.0/verfy-linux-arm64.tar.gz"
      sha256 "2ff6fc2e713277075387c892e55effaa16f6ef48c943d1a9e694dfa2bfc8e00a"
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
