# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.65.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.65.0/verfy-macos-arm64.tar.gz"
      sha256 "57448cdac6294893d311f4bfaf51f690d13e00c01b787af43a395b86cf0b8d4d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.65.0/verfy-linux-x64.tar.gz"
      sha256 "a0da8e60cf0e626a5e33c3991b2f75d978a52ae4725b681497eeb0fd83ab4f99"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.65.0/verfy-linux-arm64.tar.gz"
      sha256 "8a03fae6bee4505483c481e07c3a6a75ec6383acc28a3c4350fb91318418d49a"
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
