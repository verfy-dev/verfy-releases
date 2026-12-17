# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.76.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.76.0/verfy-macos-arm64.tar.gz"
      sha256 "3c6af9b229c38f1906ab1c6e36b97e4e97d5566eed0966de2a88134995719035"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.76.0/verfy-linux-x64.tar.gz"
      sha256 "5083301d859c03fe2d0bbd83c3b10c81982639ea3f14dd0df984c4c6fcce55ce"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.76.0/verfy-linux-arm64.tar.gz"
      sha256 "11b647aa28188ba2d7f989252f57e1d60a0526cfe08a32c1704ce87a62ed90b7"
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
