# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.61.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.61.0/verfy-macos-arm64.tar.gz"
      sha256 "3064b91c2e38c7ba12ea59145e850811c920eb0893f8990d6bc25f488c0187b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.61.0/verfy-linux-x64.tar.gz"
      sha256 "0edfc737ae85702af5c8cbe05f2f0f9d0d96e89e1d135058bbb6fb8581f819c1"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.61.0/verfy-linux-arm64.tar.gz"
      sha256 "fa41bf233be10e9a3409a9b49efaaa1d82c4797e8e013e4fdcc35a54346866bf"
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
