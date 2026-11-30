# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.36.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.36.0/verfy-macos-arm64.tar.gz"
      sha256 "5f89a15bdc08395afcb75c411cb35e18340bb17e5e24ce71f251c7ac7ac7c46d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.36.0/verfy-linux-x64.tar.gz"
      sha256 "ae797e75b1a6fe6d4d4329ba124a2f3f270771fa7fd226542025565774462d22"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.36.0/verfy-linux-arm64.tar.gz"
      sha256 "8befd8abebb5b88db27ae64470bbf5f516d6a34fddb5be5edb439133a81b769e"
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
