# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.39.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.39.1/dpad-darwin-arm64.tar.gz"
      sha256 "df1c2b9d10cb4682aebe8096e77f112290c407bb9f603d6860f34d4b8907b6a5"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.39.1/dpad-darwin-amd64.tar.gz"
      sha256 "f5fda01e5b7f764e24e3c0c1dce72199209258fb992267443d5f55ba449e5d68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.39.1/dpad-linux-arm64.tar.gz"
      sha256 "8d21397c50d909a23d62257ef4e2ebbb14aca6022c6f36d338a7554a3a2cb314"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.39.1/dpad-linux-amd64.tar.gz"
      sha256 "3d93879682bd8ec558dc0d26e9597eaab2031c39d4e049e07ab65e8cf6f67477"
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
