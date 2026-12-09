# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.34.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.34.0/dpad-darwin-arm64.tar.gz"
      sha256 "580004bca9c5091effdac23adb3a672840ed297533f65fbcc0e30e314b972365"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.34.0/dpad-darwin-amd64.tar.gz"
      sha256 "1502b4114c3afeef9ed013cb0ecb0981fdd8f1c18508dd9c087baf58c6e7dd28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.34.0/dpad-linux-arm64.tar.gz"
      sha256 "e8dc7ab647c2eec94835490f86731deaf9a8c64d5642a7e12bc43b17523955f5"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.34.0/dpad-linux-amd64.tar.gz"
      sha256 "10efc307f7a54bcada8d1ee2b6487e02081aac55d48fc78427198ddb7d98a86f"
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
