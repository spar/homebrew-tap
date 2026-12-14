# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.41.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.41.0/dpad-darwin-arm64.tar.gz"
      sha256 "2c868d3bec22917844d95b8f379b20624efd115dd835cc68277a8af385d7892b"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.41.0/dpad-darwin-amd64.tar.gz"
      sha256 "7a2f299204cd4cc852d4323bdddbb18fd13eda7fd5226ee7f8b1cf5d2690d168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.41.0/dpad-linux-arm64.tar.gz"
      sha256 "874961f99e0967892947b2817842e4cd4730ba37359f8e93330d0274d3ff3159"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.41.0/dpad-linux-amd64.tar.gz"
      sha256 "911b0dcb2270b4400635305c0452a29232d322fa16d99be906033de53219e8a6"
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
