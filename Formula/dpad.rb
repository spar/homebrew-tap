# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.37.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.37.1/dpad-darwin-arm64.tar.gz"
      sha256 "acea428211eaacfd3aa0913cd37cfaba7650e3df71e6487d2d0b4c1b6ca3d1ad"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.37.1/dpad-darwin-amd64.tar.gz"
      sha256 "a83be9b4d1c8e97120d0979b22799d788ee602e917b2e89aa790e3dcfdd54552"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.37.1/dpad-linux-arm64.tar.gz"
      sha256 "e253f38d2ad6817f36cbb2df3055f3c96a17fbe2221f45498f90f37e29381d8c"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.37.1/dpad-linux-amd64.tar.gz"
      sha256 "e97a96db882c380c06705a507ddb9285d2b1dac4f58d17c2e6a32d3390d126e3"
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
