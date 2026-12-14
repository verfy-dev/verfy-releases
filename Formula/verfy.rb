# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.68.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.68.0/verfy-macos-arm64.tar.gz"
      sha256 "b588c001132038f4af3a4d97bad0e9dd512af575414e8d93874cfd7b96ac3c4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.68.0/verfy-linux-x64.tar.gz"
      sha256 "cb9403013f7a96f9cef072b47563017d56a6efb0caff9d404871a4886bf523fc"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.68.0/verfy-linux-arm64.tar.gz"
      sha256 "1020d5b2e0ab29144d3812b7ed1e322e91e585e1d47f187d199488ef02bf0254"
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
