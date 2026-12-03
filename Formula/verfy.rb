# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.45.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.45.0/verfy-macos-arm64.tar.gz"
      sha256 "fb8d8f20d123285e92efe46f1f17cb73badee38e556d31aa12a2e4a94057a8a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.45.0/verfy-linux-x64.tar.gz"
      sha256 "cec29764ec40abe5d9788e13972fd6d98eeaada1c75eafb5cecc304ffa035d69"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.45.0/verfy-linux-arm64.tar.gz"
      sha256 "88a715ffc5e3809ccbfa73e5f0c97db6222b42e2e74ace57f61f4d0eb417c34b"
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
