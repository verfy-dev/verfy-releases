# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.71.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.71.0/verfy-macos-arm64.tar.gz"
      sha256 "f7fcb95b6d83107d9d34cd6a283f0ce9731ef476ff7e8684127a42e4f55d1259"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.71.0/verfy-linux-x64.tar.gz"
      sha256 "57174c7c18deb06cd8680794116c7246147b993a94811d780a3702ffdee2efe7"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.71.0/verfy-linux-arm64.tar.gz"
      sha256 "4ca7c2e7ce04b3f203e37278241b93d8711079b3b6799bff392b9abdbb456ee6"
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
