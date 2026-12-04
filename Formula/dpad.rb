# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.26.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.26.0/dpad-darwin-arm64.tar.gz"
      sha256 "557c03262497634f98dff1d7195d6d61b4e47489161afacad1ece51da0e91415"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.26.0/dpad-darwin-amd64.tar.gz"
      sha256 "28fc2a78410784dc881eed671de5926bb7cc91e2649eaf89013bc6f53e9e9df2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.26.0/dpad-linux-arm64.tar.gz"
      sha256 "a1c22884a530291cd1c4792e05d425000bcd00851605e535d24fe000477bd957"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.26.0/dpad-linux-amd64.tar.gz"
      sha256 "78b56adc01f32216ac852ab6c94a5a0a7f3e6af918128cc3651894e07bc281b6"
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
