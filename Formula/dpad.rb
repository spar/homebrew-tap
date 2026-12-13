# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.40.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.40.1/dpad-darwin-arm64.tar.gz"
      sha256 "cd6772c0530dc79995f1f1738ce3931e164831b2362c80964672ec33fe616978"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.40.1/dpad-darwin-amd64.tar.gz"
      sha256 "6fb895bab0c6b0738e653157cb5fe7c01780e75b8e51d5446c8b9a0427a5c74f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.40.1/dpad-linux-arm64.tar.gz"
      sha256 "82e11772f8d251e36c9b13567960c0ef814e82169f767d5dffed7e00d02d9ec3"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.40.1/dpad-linux-amd64.tar.gz"
      sha256 "668d40d0bdc62bc0de08993d85fb90d0265cc4c951d36f4c12a3890ae64ef4ee"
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
