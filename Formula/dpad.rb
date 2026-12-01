# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. One screen to rule them all"
  homepage "https://github.com/spar/dpad"
  version "0.22.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.22.0/dpad-darwin-arm64.tar.gz"
      sha256 "1d18997d31b345e93b47ad952fc3723847e533714542e58c703b8c3ba1592cae"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.22.0/dpad-darwin-amd64.tar.gz"
      sha256 "e677b06501c65b71f6e0f1ab8739bd4becc3c50869057e640e17fa711c241b89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.22.0/dpad-linux-arm64.tar.gz"
      sha256 "66fb576f98a39e0281b43c2426a369de93249fcf0baa143a2cd0f640612fcf4f"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.22.0/dpad-linux-amd64.tar.gz"
      sha256 "b295a05b2800ada60bb55fabaf5356b324c3909533e8489f54a0206c8aa475c9"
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
