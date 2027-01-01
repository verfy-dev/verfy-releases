# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.85.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.85.0/verfy-macos-arm64.tar.gz"
      sha256 "b3dd1af4d01508fba51d51161a63a3ce07daf2b9457d0532434a3c86c6e39c02"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.85.0/verfy-linux-x64.tar.gz"
      sha256 "97f4e98795cb4967242a39bafdda4c665d68300db3dc3faa24a09a5b47efad8f"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.85.0/verfy-linux-arm64.tar.gz"
      sha256 "70851c9c559f3e84feb1dbe9b378e62094a34d0edf22674be8983aba423e6f96"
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
