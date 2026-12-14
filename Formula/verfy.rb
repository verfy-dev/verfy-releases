# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.64.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.64.0/verfy-macos-arm64.tar.gz"
      sha256 "9074864db38c7773af3bedef60d8894b80fa0e881932491fa2cb27b09324ea73"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.64.0/verfy-linux-x64.tar.gz"
      sha256 "3f572a5814fbb035059bc2d3292700d58963bfe9490752c0b80d7bb100f714cf"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.64.0/verfy-linux-arm64.tar.gz"
      sha256 "4098cf7d47a69a265778a5ba807e736098b6abeef66c1719815ceb006c341a1a"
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
