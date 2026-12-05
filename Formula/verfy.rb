# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.50.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.50.0/verfy-macos-arm64.tar.gz"
      sha256 "2accfd9e547d9514b90aa76b9909358c40024b0e50ec53e67d42787bff0ee844"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.50.0/verfy-linux-x64.tar.gz"
      sha256 "72fc3b3ea1bf30b43ade70fcad4c22706145732dbfc93217b158795266729380"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.50.0/verfy-linux-arm64.tar.gz"
      sha256 "e68a43a106fef9a0057f261a45c44d1467cacb7896c9aabac4882afd268312d9"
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
