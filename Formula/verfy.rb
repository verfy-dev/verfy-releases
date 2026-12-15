# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.70.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.70.0/verfy-macos-arm64.tar.gz"
      sha256 "79b4e46cca478447eaf2d1d5efbc7afbf7bb2033d686cc6dee19694332252072"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.70.0/verfy-linux-x64.tar.gz"
      sha256 "1c3a8c912854a36ac949aaa03d5926a3b1ff154c064c4df8d76ebb9e51a5b08b"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.70.0/verfy-linux-arm64.tar.gz"
      sha256 "bd19181c4cdd44e484a7f1011178bbb2de3d58b7a2859446c0914a9deca607bd"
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
