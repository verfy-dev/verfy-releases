# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.86.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.86.0/verfy-macos-arm64.tar.gz"
      sha256 "97c924fdfde8cc9463a3a59b5aafb6dfb39c3b0f9d6813012a5460fdd39000fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.86.0/verfy-linux-x64.tar.gz"
      sha256 "908c2abcdd9d876ecb6b3fda22f85511ed62d75cb03081d58f74d128c67d93f8"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.86.0/verfy-linux-arm64.tar.gz"
      sha256 "70a3c74f20425a321f18e686dfc6b1f47f84b0c3551c2c562d35f72c865e842b"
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
