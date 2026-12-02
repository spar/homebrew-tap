# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.24.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.24.0/dpad-darwin-arm64.tar.gz"
      sha256 "469ba4310d0011f06d3633f3ebbcd392c9985fc1175b3adee5aaa33cd5c44ab9"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.24.0/dpad-darwin-amd64.tar.gz"
      sha256 "4a273ad15e887c0a2086c85a7fe2831e6cf4021b949741627b9399aeaa4c6f03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.24.0/dpad-linux-arm64.tar.gz"
      sha256 "0801ae1bb22161d681b5b3cba3ca18c830c5358d51bcbff0f79fd1625878076c"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.24.0/dpad-linux-amd64.tar.gz"
      sha256 "64c5dde45296e3b93313435abe515f72c21f3f2a39ebf65649de7049dd2ee42f"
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
