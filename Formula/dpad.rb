# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.29.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.29.0/dpad-darwin-arm64.tar.gz"
      sha256 "bd863de2ea7c1f8f0f993a3a09bb088a4410433c309dd27f8c138d15f76494f0"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.29.0/dpad-darwin-amd64.tar.gz"
      sha256 "0fec98504962d22c70896cd692e3cba7a416e6cc17fd4b9ce07550a1c340cd77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.29.0/dpad-linux-arm64.tar.gz"
      sha256 "83bea1f46cad2c6ca7f39a7e5552bc30f3f8848e3c163ba7255c8299550984b2"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.29.0/dpad-linux-amd64.tar.gz"
      sha256 "8f30d67aa5e7358a9f4c9bf1dfdb7de819d5306609f5ae0f08800d41eb30ba43"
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
