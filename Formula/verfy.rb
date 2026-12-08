# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.58.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.58.0/verfy-macos-arm64.tar.gz"
      sha256 "b546e554866c229fb5f33c837ace732bddbe1c58cb57582df699e0812bc7d795"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.58.0/verfy-linux-x64.tar.gz"
      sha256 "e57c613fd087977385929d08226205108ba18c0e019379c38f4fe7613570c95f"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.58.0/verfy-linux-arm64.tar.gz"
      sha256 "6f77fd1e1461b25e44875a08b2d47e5966352678e562021c2b51327ee72958ab"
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
