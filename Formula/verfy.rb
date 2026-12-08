# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.59.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.59.0/verfy-macos-arm64.tar.gz"
      sha256 "3e52c0e6716ec32fc35c5e3c68ca4eea640576ad2ae03e1daeedd7918c7539d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.59.0/verfy-linux-x64.tar.gz"
      sha256 "c69046bf634399bf3e5caa7e25e88869e0bd5f648b96616b556348cbae055959"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.59.0/verfy-linux-arm64.tar.gz"
      sha256 "78543386cb01ec970b8a210aefc801b59a45cb30559f30c0c897ff9bfba7d7ed"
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
