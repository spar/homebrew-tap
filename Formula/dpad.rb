# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.35.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.35.0/dpad-darwin-arm64.tar.gz"
      sha256 "39c22ffc6390a4bdd4ff736ae54b09b3ec2e17253f5cbf2717cb58bae7be510a"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.35.0/dpad-darwin-amd64.tar.gz"
      sha256 "07c8e48de1530eb72596ee3ade0f3aca5c55cf4e67b977ca08510bf39a8acaaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.35.0/dpad-linux-arm64.tar.gz"
      sha256 "5f581399a724c9ba063fbd323b6c6331540f9a7c4b95fc934d008141450679b8"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.35.0/dpad-linux-amd64.tar.gz"
      sha256 "4960db9a91380b43b30f90cfda3d708fc428b82430abf01a1eb78da27c800820"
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
