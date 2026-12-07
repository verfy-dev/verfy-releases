# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.52.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.52.0/verfy-macos-arm64.tar.gz"
      sha256 "7b8440701297c848e25fa428dadd913cc71e84aa04dc13f04c4a6e89b24082ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.52.0/verfy-linux-x64.tar.gz"
      sha256 "f875bcc0a32e330b053ff447aa5a83fa371a2da21f2dc5a4eda4dd8ed48b12d9"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.52.0/verfy-linux-arm64.tar.gz"
      sha256 "5a7420e1abb6f2123184a47a04f21209c8e760a3f5848f14bf275a3c4ecb1b20"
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
