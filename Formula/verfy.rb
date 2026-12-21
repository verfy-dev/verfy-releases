# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.81.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.81.0/verfy-macos-arm64.tar.gz"
      sha256 "9c052defe8121a44ec255b23ec4c7bc718b0f189c7123d6c946471b4cc2b8464"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.81.0/verfy-linux-x64.tar.gz"
      sha256 "c4f17a2e0ac3387fdea526edddaa2e9931ecfcd1898bc47b12c9f104d2778278"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.81.0/verfy-linux-arm64.tar.gz"
      sha256 "7532811c587b5a741c1e890c1eae839df211bee5fec60856ee2bbc19ee0a8331"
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
