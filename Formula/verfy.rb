# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.39.0/verfy-macos-arm64.tar.gz"
      sha256 "510c973c1ab7cd009a678af0f92f8b439197fc1556bda45d2351e784185db8a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.39.0/verfy-linux-x64.tar.gz"
      sha256 "fd03696fb3b37429ff78d90a952885d39f5532b54606d3e8b12c72ca9db3355c"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.39.0/verfy-linux-arm64.tar.gz"
      sha256 "bae4ed66c95ebc31a01787393f3921b474ac2c5f4d033695cd9271786f464c25"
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
