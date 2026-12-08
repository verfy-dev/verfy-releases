# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.56.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.56.0/verfy-macos-arm64.tar.gz"
      sha256 "b1071f631011ea506bf72569e05bdb9f764e851374f4d13758fc48e95ca23798"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.56.0/verfy-linux-x64.tar.gz"
      sha256 "36ec13c0cefb4dcb7e96be1f891fc4f7050e6bdbc4d000069b9a8a4cb6631696"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.56.0/verfy-linux-arm64.tar.gz"
      sha256 "dd835875473d08641809527852285804ca7a7286e993ad171841c90d2718e6b2"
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
