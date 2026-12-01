# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. One screen to rule them all"
  homepage "https://github.com/spar/dpad"
  version "0.23.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.23.0/dpad-darwin-arm64.tar.gz"
      sha256 "b77c3c038e30fdaf2c45ab5a99ec4d9eb2522222e0451622bbe4acab665a6f80"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.23.0/dpad-darwin-amd64.tar.gz"
      sha256 "a3708d3c83fdb513c2cdc69b04896bc747b125615481052a29ac1773164126a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.23.0/dpad-linux-arm64.tar.gz"
      sha256 "e50d1e23b9494f4f135a1846f902659697e5b2764f1d2c609f7c6da67c0372e3"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.23.0/dpad-linux-amd64.tar.gz"
      sha256 "f136d11609d4925bc08490d5a6cfcae82bc8c545696fbbe0716cf9464bd4cd04"
    end
  end

  def install
    bin.install "dpad"
    bin.install_symlink "dpad" => "dp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dp --version")
  end
end
