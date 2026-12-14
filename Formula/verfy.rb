# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.66.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.66.0/verfy-macos-arm64.tar.gz"
      sha256 "d332c98c8ab55b43e2ff8df99b2296fa4910c18329a5da723ac83d0ce6363eb1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.66.0/verfy-linux-x64.tar.gz"
      sha256 "2f07cf6bf146ea75271c505a726992b364be630a85baa27e5165631e918a5ca5"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.66.0/verfy-linux-arm64.tar.gz"
      sha256 "27bd20ee58c4f355b8ab869c3d00557331e26ad1ed85582466334848f46521d0"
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
