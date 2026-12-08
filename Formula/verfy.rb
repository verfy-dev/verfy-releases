# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.55.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.55.0/verfy-macos-arm64.tar.gz"
      sha256 "59e662bbfefa40d6a563c647da80467985fad666dd8645d544ef3c92325b731c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.55.0/verfy-linux-x64.tar.gz"
      sha256 "186949c7a6a8b8602f7abdb22fbb5e547bb8baf8beb581105eb0e0012a441d6d"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.55.0/verfy-linux-arm64.tar.gz"
      sha256 "9b4f3e1446802dc81f2b13256894c994a8d8b59c93fc55f715a7ccd9f33cf771"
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
