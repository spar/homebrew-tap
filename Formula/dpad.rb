# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.32.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.1/dpad-darwin-arm64.tar.gz"
      sha256 "2736190612c3a6e63355679abccd9452d78019f13fbb4767b0124d29d15334df"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.1/dpad-darwin-amd64.tar.gz"
      sha256 "5c9f33c85b27fba8c89f5076a91b55395cf5c63ae67f57594ea759aedaf3bd3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.1/dpad-linux-arm64.tar.gz"
      sha256 "c0e4e0637f59a57d62255215f6cac83bbbac67ff455f0386b0710ff218084744"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.1/dpad-linux-amd64.tar.gz"
      sha256 "4402ece34de49df759231221aa2c59c8b6af03a81e35a7f042b782d5f1505bc6"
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
