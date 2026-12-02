# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.40.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.40.0/verfy-macos-arm64.tar.gz"
      sha256 "eb649d81a1a43ed89f45b16153d72084acd617731da00932539054ac6323b73d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.40.0/verfy-linux-x64.tar.gz"
      sha256 "29830ba807f12cbad22de75bdad1882d2a5dfa7b4384bb4af0a36036f5fbbc04"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.40.0/verfy-linux-arm64.tar.gz"
      sha256 "7b1429d182071c55eb9cd14598a4d300e78a3955d02b70f8af57619198ac002b"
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
