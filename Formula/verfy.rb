# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.84.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.84.1/verfy-macos-arm64.tar.gz"
      sha256 "4fc222b88060aa299b3061484e0413887531bea48075b7841507c5d417fe0957"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.84.1/verfy-linux-x64.tar.gz"
      sha256 "4e0cd328d76fe1c6849c047ec7fabfae12b0e10c5b12140c9749781472a5dfbb"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.84.1/verfy-linux-arm64.tar.gz"
      sha256 "f8163824764fb54b083d63ebee9e0270e11d4f392586cb7217af4452621a53f7"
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
