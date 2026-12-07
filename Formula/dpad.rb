# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.32.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.0/dpad-darwin-arm64.tar.gz"
      sha256 "4f8a1872d394376f8b01e7b9cbdc3cc0ba7ba9c656dfd41837243512c6da419a"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.0/dpad-darwin-amd64.tar.gz"
      sha256 "38ebe01a0de7dcd45a414847f5be7e948fc0a0c3ea52f00b0c6b8d6704a39321"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.0/dpad-linux-arm64.tar.gz"
      sha256 "7e10763611430cdd5c61b0e3a6cc8796f5ea3e446c93f2c4bff0f25e8139ea18"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.0/dpad-linux-amd64.tar.gz"
      sha256 "7f404407b518dfcbe5b19ac82386dc4d5966da91148dc87cbd8ba956376e25ee"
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
