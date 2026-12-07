# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.53.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.53.0/verfy-macos-arm64.tar.gz"
      sha256 "5034a6a61235d0144d454f699c9c88980d016a5c6635a9aa6fe8f638036cf601"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.53.0/verfy-linux-x64.tar.gz"
      sha256 "884131479b2f0d39301c159aaa07d079c17eaf0581800568a965a1109d5b98f7"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.53.0/verfy-linux-arm64.tar.gz"
      sha256 "dce2d54551e2ec4d09061b624cff32fa6857bcc7c8c6ed9a3c50b20fb855b85d"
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
