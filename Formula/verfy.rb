# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.73.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.73.0/verfy-macos-arm64.tar.gz"
      sha256 "1d396e2666fbb5dac98dbeadbf03e41d0d55739862c70aa6b9253a179083731b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.73.0/verfy-linux-x64.tar.gz"
      sha256 "b39e0463ca6f8cfa17407ca8ab615bbb222b2e122528052cde3a34dc52f0933e"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.73.0/verfy-linux-arm64.tar.gz"
      sha256 "3beb1070feaa9f67ed5c54df90e70fed4e6abb7411a8db78b34b35ab79124c6c"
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
