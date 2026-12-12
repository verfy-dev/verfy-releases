# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.62.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.62.0/verfy-macos-arm64.tar.gz"
      sha256 "c12150b0b4b0731fd0a6d8067a94c29173dace91f1fd86fcafc8077151c64767"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.62.0/verfy-linux-x64.tar.gz"
      sha256 "87ae0f54a72095f3359a17f034b3bc285bc39def680c9fbf5aaab61771885df3"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.62.0/verfy-linux-arm64.tar.gz"
      sha256 "a1df2aa352eccb1b4cbe210e0ab95a9063e051a6c6d1bfbe1b8642151f541a4b"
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
