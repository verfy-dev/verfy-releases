# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.77.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.77.0/verfy-macos-arm64.tar.gz"
      sha256 "eaf5649f3d6d21dab31442009802bbbffefbc003d18849de679f4720c34536a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.77.0/verfy-linux-x64.tar.gz"
      sha256 "cca5817ef8965856168528d53738959ae68d51bc3c59150376fe27a5ef5d488e"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.77.0/verfy-linux-arm64.tar.gz"
      sha256 "9fa86e01f562e673830461a1fd14bb0eff2d6ddb76551bf56e4e1ade3aaa5a25"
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
