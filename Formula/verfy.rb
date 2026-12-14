# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.63.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.63.0/verfy-macos-arm64.tar.gz"
      sha256 "a4999b731a16e17fa36a0491ad30051e0891abffef03fb27fdaf1a7eb106515e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.63.0/verfy-linux-x64.tar.gz"
      sha256 "ce9f57ace5e30e9681892a1737bf6071395071de5849fc4c1286bfd32246ef1d"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.63.0/verfy-linux-arm64.tar.gz"
      sha256 "f538f3002d8a79f89d119daa58bba7feb518ddbc39c78fd4d4df391352dc6be2"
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
