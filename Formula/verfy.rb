# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.60.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.60.0/verfy-macos-arm64.tar.gz"
      sha256 "abff27e1721beddd4163fcc51147a98710b6fdd37e745b133dfe0103e707bc2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.60.0/verfy-linux-x64.tar.gz"
      sha256 "2a211555d805c56a2675aa3a229c2aefc8f278902449bde5ef331a9640dff54d"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.60.0/verfy-linux-arm64.tar.gz"
      sha256 "e1e3d21d987e2cd5fd33e89bc7640f8d2c9e8582f92e6989c4049bee25b84c32"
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
