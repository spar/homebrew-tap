# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.31.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.31.0/dpad-darwin-arm64.tar.gz"
      sha256 "907adb94067ebb728219cb3941fa26a78d18facb382586c21c6f044683176aa5"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.31.0/dpad-darwin-amd64.tar.gz"
      sha256 "8bba0afef387279d598ec6bfcd1659c6a0d0082fb649536563a52b04b0e20e7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.31.0/dpad-linux-arm64.tar.gz"
      sha256 "0ef8eae29d594aa0fa9de91dc93beda65b1081ea553b151035afbd983ef845c1"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.31.0/dpad-linux-amd64.tar.gz"
      sha256 "efd6f11435c2aa7634eea668e9cfac6e9aaf0e4403e93431a5450f532a5b023e"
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
