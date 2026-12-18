# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.44.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.44.0/dpad-darwin-arm64.tar.gz"
      sha256 "94416261832a9cbafa56f6a72daca3eb55e6f84cf75c0367a09a43818a550644"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.44.0/dpad-darwin-amd64.tar.gz"
      sha256 "da498b3bda9fffe5dc78b3cf72df89942a1f8c2d09a5eb717a24d6779cf62546"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.44.0/dpad-linux-arm64.tar.gz"
      sha256 "88ff659e9eac99a7185cc6f96d0ff5c3d1378da6f84093c70e146b83ba1cfde4"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.44.0/dpad-linux-amd64.tar.gz"
      sha256 "07d8c3dd7cd912941870481e996ceee5d2b3a3598546f22dab9cae1b6a249ebd"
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
