# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.43.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.43.0/dpad-darwin-arm64.tar.gz"
      sha256 "52cfa10d4815fd9257c5ac46813c8901d7a04062e35ad1b0a8511eed7d317201"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.43.0/dpad-darwin-amd64.tar.gz"
      sha256 "3bf451f5b14759509f6f213229c3f4aa0dfa2b080b4e61528f5fcbbe75ff4b07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.43.0/dpad-linux-arm64.tar.gz"
      sha256 "2c938c2f8efcd2adc440b604c9961c888a5d95e72295583a893f51f857e50277"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.43.0/dpad-linux-amd64.tar.gz"
      sha256 "4b4523d53f3aa7418d84c574130c45bbed744f8e0e2616c526b15edbd66d96e9"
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
