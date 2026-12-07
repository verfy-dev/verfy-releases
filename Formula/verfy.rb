# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.51.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.51.0/verfy-macos-arm64.tar.gz"
      sha256 "db1331842e90c08633955bc658a3c32b200b0ecf65f58b896a2e2d4d6d0d97ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.51.0/verfy-linux-x64.tar.gz"
      sha256 "33e7945e0c0617fe5665e891ce4f675a146bd7b75927d00c6b45790b5ea835cb"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.51.0/verfy-linux-arm64.tar.gz"
      sha256 "e3369466139a57514f8ebcf14c312a99a0983ffa48b05305ed1c23d28297135c"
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
