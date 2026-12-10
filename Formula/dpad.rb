# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.39.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.39.0/dpad-darwin-arm64.tar.gz"
      sha256 "202621a6fe6e891ac9b5d2154476acf0171166e2434d342bfaa0c2904f69146a"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.39.0/dpad-darwin-amd64.tar.gz"
      sha256 "50a642d4acd8a588747371259aa7ef8acc64df26e38c92807d73c847a0d560cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.39.0/dpad-linux-arm64.tar.gz"
      sha256 "0e6a52d0a8b10ff56cd3cdf0d72dac3d33a2fe66376fc060ca069a96793a3e91"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.39.0/dpad-linux-amd64.tar.gz"
      sha256 "23498d7263c1466aac25d6e94461c4079f9eec1aa03f4c055f52e2cfe4f42f8d"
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
