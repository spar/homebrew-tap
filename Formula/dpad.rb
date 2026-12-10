# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.38.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.38.0/dpad-darwin-arm64.tar.gz"
      sha256 "72656f1809caed2dbe160f9d925d635a2aaee2087f8804bda683afee61104818"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.38.0/dpad-darwin-amd64.tar.gz"
      sha256 "ebeb17a8d3932f756585d00dfaf9f2dcd17014bd58dbd94c823e5019982ef971"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.38.0/dpad-linux-arm64.tar.gz"
      sha256 "c5875df4e08558893d4251440013393d0be4b7337f8e742d7e4784c890fbcb16"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.38.0/dpad-linux-amd64.tar.gz"
      sha256 "d4b01cf30f8144444d53916e9e14be5deabbb61aaa1a4909f83c1048bff83f7a"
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
