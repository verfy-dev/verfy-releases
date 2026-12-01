# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.37.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.37.0/verfy-macos-arm64.tar.gz"
      sha256 "c25040b2851fe2751579416378b1c224a4d28bddce9ef0ea8294029dc7c25929"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.37.0/verfy-linux-x64.tar.gz"
      sha256 "003836accee707ed4f1a1aa438214671ec2f30b045744651adeb8a691c7a3502"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.37.0/verfy-linux-arm64.tar.gz"
      sha256 "1c5a0352f551a759acdf41afa801bf6a3c4e09af044b1b944962316b484195ae"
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
