# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.54.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.54.0/verfy-macos-arm64.tar.gz"
      sha256 "bc9a63706c4126d0f3d261120a60c0409f183fee0464ed71f7336d076c751560"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.54.0/verfy-linux-x64.tar.gz"
      sha256 "498d6cd7143c7ed749adaa2a309a4bc15e823c4d13a4297f64bb394afc772cbd"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.54.0/verfy-linux-arm64.tar.gz"
      sha256 "dd0f77dba233a36a4e7fb57c1ca819d6521279cc6822fdb8537cd84675df1440"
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
