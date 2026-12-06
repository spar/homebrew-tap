# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.30.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.30.0/dpad-darwin-arm64.tar.gz"
      sha256 "25c78872350a266b0e58dc367035b4198a210e7da73e5780ac69c2df53225405"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.30.0/dpad-darwin-amd64.tar.gz"
      sha256 "03eebfba223d42908e7297316c16743adfd61e943a310c0afba8c48e0f94f784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.30.0/dpad-linux-arm64.tar.gz"
      sha256 "b75bbce1f1930dd7df90fcdb0ab34bdc3b175b12aba7d3ba2ee63a4a58a48b59"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.30.0/dpad-linux-amd64.tar.gz"
      sha256 "cd92af75176c4999d2d1f515c22293d37f03e8c411df6ffed3d75f4d608afee4"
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
