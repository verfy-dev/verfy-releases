# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.75.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.75.0/verfy-macos-arm64.tar.gz"
      sha256 "d6ed0cc09080bded181a2809d856838d04892e0f5bea61c17f19c7c769b4d753"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.75.0/verfy-linux-x64.tar.gz"
      sha256 "017577cd8aba3b7b6a9ef72c7091b95065e499155eb0581ff1f33772db6c7617"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.75.0/verfy-linux-arm64.tar.gz"
      sha256 "55cb8e59cc72e14873099ce6df42774d912e4ce532d0e6942a806cf30f71a640"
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
