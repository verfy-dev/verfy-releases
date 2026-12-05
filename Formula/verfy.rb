# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.49.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.49.0/verfy-macos-arm64.tar.gz"
      sha256 "363ab0ab1674d2d63f458f3f0638539a103e22f5bc3f209202cddb172206e732"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.49.0/verfy-linux-x64.tar.gz"
      sha256 "4a3ec0c9cd10cac6f91826350ddd1fc0e524fc9854b28a28e1693402b3a730ef"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.49.0/verfy-linux-arm64.tar.gz"
      sha256 "d499762fd94d9ed232340295ecca5ecb3c3afd7dbf48776d0432f6930cbaba7a"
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
