# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.78.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.78.0/verfy-macos-arm64.tar.gz"
      sha256 "5f6a7337fa01b4fa127fed13b5d41db210e8f0202862b0d97b719eb667f738c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.78.0/verfy-linux-x64.tar.gz"
      sha256 "ee15f059d258545fd38a13d9d0b6bec72a18116af8a34464f4c8b41cedc8be0e"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.78.0/verfy-linux-arm64.tar.gz"
      sha256 "66249add3338d12d377b36a2ed3f5832161c6cabfd31b2544ed54d0012d443f1"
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
