# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. One screen to rule them all"
  homepage "https://github.com/spar/dpad"
  version "0.21.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.21.0/dpad-darwin-arm64.tar.gz"
      sha256 "db779e4b17cc6d7c06bb39a926802a6e53c591d62489ccdc8217089819319e5e"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.21.0/dpad-darwin-amd64.tar.gz"
      sha256 "49a1f1c141cd4795578e94b9fc2e96c53166674c3793b1c9b18bf931d990a9a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.21.0/dpad-linux-arm64.tar.gz"
      sha256 "951d2b5853733164f8d59afb17ddcb6c8e4d21fbd28775a9762d08ddd354739d"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.21.0/dpad-linux-amd64.tar.gz"
      sha256 "2657eeee5fa2b43a6954bba166433684d675956e69a4ae1f08b7b29b3170b547"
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
