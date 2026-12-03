# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.48.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.48.0/verfy-macos-arm64.tar.gz"
      sha256 "966a7a490224b3217ac0e139d7e6a24452a0a7ebc9233f1ba3eae16b165f8e3c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.48.0/verfy-linux-x64.tar.gz"
      sha256 "c9cdf794a2411c2dd877a1ff7312815372db5ac64e4186cff2715b32de493881"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.48.0/verfy-linux-arm64.tar.gz"
      sha256 "ace8096275779f466d08c3fbde2f990488fe6befe7c3c14e08a895bfcc4046ff"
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
