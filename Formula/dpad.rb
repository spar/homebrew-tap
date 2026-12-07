# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.32.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.2/dpad-darwin-arm64.tar.gz"
      sha256 "8900ebc9be42a2a398dae27311ead50a8f4ce96e476a76d7354ff0221e069a50"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.2/dpad-darwin-amd64.tar.gz"
      sha256 "19b55aef269016d6f1755afb5ec6910b0feb267bf5034f4de6ebfcb80c300e77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.32.2/dpad-linux-arm64.tar.gz"
      sha256 "8d52893409dcd5ebeb9f99bcee427ab0a2de80ce2c3a740818b44261bbf1f835"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.32.2/dpad-linux-amd64.tar.gz"
      sha256 "92898889e4498decaa2b117ddb01ff1b4a1a5d77dae9d9f7ee9a50f1359ffd13"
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
