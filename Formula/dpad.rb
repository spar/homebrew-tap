# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.25.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.25.0/dpad-darwin-arm64.tar.gz"
      sha256 "8f94a7bd1ff5e838d77e7c3733ef1dc9ceee5a1475f808e0e0fceb6558bed716"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.25.0/dpad-darwin-amd64.tar.gz"
      sha256 "9b7da0bf4e8d1c83a580e0f6820fafba7c3d525362ed18352c1ea21e4facf439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.25.0/dpad-linux-arm64.tar.gz"
      sha256 "459a423d5900e4940567e30cce83f4986ea4fb704eb2400b5d43b6babc0235b8"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.25.0/dpad-linux-amd64.tar.gz"
      sha256 "6821d58516f94ffb7b1ff50e63c1caf7424103cb8452107e0ffb3113c8fc1f4b"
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
