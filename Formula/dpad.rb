# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.40.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.40.0/dpad-darwin-arm64.tar.gz"
      sha256 "69f280700ef816a5232a41ea29acd542d7685b11edf7045de975bbf72a89994e"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.40.0/dpad-darwin-amd64.tar.gz"
      sha256 "58392b4172770098d1e3aa05e43f05ef71bc475d4a43ee37780a780bc5b6176c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.40.0/dpad-linux-arm64.tar.gz"
      sha256 "5b67feac154272f21c5b833c9c3abb9331b889927251723237d2902a4871d0e3"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.40.0/dpad-linux-amd64.tar.gz"
      sha256 "3b036d00811316a3674a15f2b0f05263eee5612bda4443596909690707b68013"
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
