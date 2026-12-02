# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.41.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.41.0/verfy-macos-arm64.tar.gz"
      sha256 "481f362fedaf93979127b8d20fb80f947486469e263904b214ee4fe4d273a8b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.41.0/verfy-linux-x64.tar.gz"
      sha256 "56318b271bd0930f5ec470db3cb48c07e5a95bb71251ccbb7775f56f2c50edb6"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.41.0/verfy-linux-arm64.tar.gz"
      sha256 "34578b71133b1e1248c076c0369e45f58da6461bfca3f497d7e827b0c6cb5007"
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
