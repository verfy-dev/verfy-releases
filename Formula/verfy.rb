# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.43.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.43.0/verfy-macos-arm64.tar.gz"
      sha256 "4f109b36871d572bf2cd413fb66d7e3006eea96c624671febbca1890320ae50b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.43.0/verfy-linux-x64.tar.gz"
      sha256 "aa65cdebfc98794ac277b9179d27fb2dbbd6b60734ef3830b0398520d71d955b"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.43.0/verfy-linux-arm64.tar.gz"
      sha256 "6e3174f34b8b9cae34236306142f8bc87815703dad3994f826540735a17702b4"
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
