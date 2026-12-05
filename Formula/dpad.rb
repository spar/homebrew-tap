# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.28.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.28.0/dpad-darwin-arm64.tar.gz"
      sha256 "bb17aa76f773d932446a4b40d0f592f731d31675d1290e26063ecf8e8dc212e5"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.28.0/dpad-darwin-amd64.tar.gz"
      sha256 "b4fa329fdf3e1d6b9c01c0c7d40666e41921a1a6ef4a85b7a904802ecfe3e244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.28.0/dpad-linux-arm64.tar.gz"
      sha256 "00d27f8be17a41bb469e607a3528323a97d85e353d900ec46c4946eeb6d9c0c8"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.28.0/dpad-linux-amd64.tar.gz"
      sha256 "827aad939489a1b3f83de84f3629b18bc3f5182566734c162504f7cdaa89c4d0"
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
