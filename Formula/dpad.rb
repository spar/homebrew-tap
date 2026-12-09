# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.36.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.36.0/dpad-darwin-arm64.tar.gz"
      sha256 "96e365736d167557e127ce82eb93b9f90a988848b330e9cff39e31cebb7986a8"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.36.0/dpad-darwin-amd64.tar.gz"
      sha256 "b71f605cca2bcaec807c6cf69adb0c817a1ffdbabd0df1754b6a71ba425883d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.36.0/dpad-linux-arm64.tar.gz"
      sha256 "dd50af7ace0dbfec6ced4e4e53454e605318124fc35aad041e633ab234283151"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.36.0/dpad-linux-amd64.tar.gz"
      sha256 "0bcefc43ce03dce481f303f6dd6ab86b129b16920a3ca4c74a6a5039f7915f65"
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
