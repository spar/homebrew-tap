# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.37.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.37.0/dpad-darwin-arm64.tar.gz"
      sha256 "272a9aa3b58cff6f450b888cde0cfd85a41f036791f77e08b5aaf618bbaaa800"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.37.0/dpad-darwin-amd64.tar.gz"
      sha256 "23dc6b80e2bf8c7cc681c974c6110b864023af9a3d660b0de7f7a259efa6d06e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.37.0/dpad-linux-arm64.tar.gz"
      sha256 "e6b93bc791dff04254bb39e35900c22ce17e9449a6b47199dc021667d1347331"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.37.0/dpad-linux-amd64.tar.gz"
      sha256 "2d3ef21028d927487a1106409a91e22fb33713dc8102e1bde05c95c2cf7135fd"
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
