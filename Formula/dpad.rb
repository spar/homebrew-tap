# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.27.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.27.0/dpad-darwin-arm64.tar.gz"
      sha256 "95b08c5fe7ffbfe6e16afd5037012bfeb152a98928972c5ffb525bb2b0aa1900"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.27.0/dpad-darwin-amd64.tar.gz"
      sha256 "d5ff3db8f35805c2e1e49c7fb964f0d909e61c4d6f499c3ed99d92a4ef5f4c45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.27.0/dpad-linux-arm64.tar.gz"
      sha256 "be155933019ab6525f46c770b88c5dae4bad39ce57eccdeb18291dd338344235"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.27.0/dpad-linux-amd64.tar.gz"
      sha256 "32a3af4c33ddaee6d9b5cc4299ff12f6651735ae3a52a34d38d5edb50cb5ee74"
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
