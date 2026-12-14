# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.69.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.69.0/verfy-macos-arm64.tar.gz"
      sha256 "b9dff7a1e861e6082b2d3fe502d473a05fd3e9e94628831afd0e293cbbfd6bc1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.69.0/verfy-linux-x64.tar.gz"
      sha256 "f273dabb48417100f881c71f7121e20ede3c2741db1c8bc9064accc3614c95df"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.69.0/verfy-linux-arm64.tar.gz"
      sha256 "bdd6c666d82063dec234ce54467d73070a7ee76dd6a0ea2f6f578bf8df47e550"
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
