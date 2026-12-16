# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.74.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.74.0/verfy-macos-arm64.tar.gz"
      sha256 "9cb890e8fd16c43a3bae684bc5b04dc97cea0f61ea3570c0457fb24112c52c19"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.74.0/verfy-linux-x64.tar.gz"
      sha256 "db9f0b91fe50fbb15fe6d794214b57a2ba5c2209e2e9bead593a074640610e64"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.74.0/verfy-linux-arm64.tar.gz"
      sha256 "ce5d45b85d573b06e04cc58840e3919b38ded738894aa189f256dc38038ab8a8"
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
