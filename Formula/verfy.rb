# Written by scripts/packages.py for each release; do not edit by hand.
class Verfy < Formula
  desc "Lockfile and guard for the MCP tools and commands your AI coding agents use"
  homepage "https://verfy.dev"
  version "0.72.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.72.0/verfy-macos-arm64.tar.gz"
      sha256 "f0120bf75bfdb5762442945ccd965030c8dbefd6affed5559833b617eea37f42"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.72.0/verfy-linux-x64.tar.gz"
      sha256 "c7351fb99e12193462e836975c2b0f26292643d9960defb3c4567520d523357e"
    end
    on_arm do
      url "https://github.com/verfy-dev/verfy-releases/releases/download/v0.72.0/verfy-linux-arm64.tar.gz"
      sha256 "36c8dcbd3ef7b06b2dfe0e74e87d3988d20a662654cfeded0f6b36dad1c0ae15"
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
