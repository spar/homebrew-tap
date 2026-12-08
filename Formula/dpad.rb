# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.33.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.33.0/dpad-darwin-arm64.tar.gz"
      sha256 "c7f3ec8f775f858ab1c4617cfa625bd5ad126faf2d98e79e60b9fcfa552b3614"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.33.0/dpad-darwin-amd64.tar.gz"
      sha256 "de75f8a5af6b702fc12986664318d45e83a3b62e7bedd6e2043bc796c43b9c6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.33.0/dpad-linux-arm64.tar.gz"
      sha256 "75d757b437bda93153feae0be6f0c5781f8afbc5d478477d72f29b42f82f3700"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.33.0/dpad-linux-amd64.tar.gz"
      sha256 "0e3cb07e623213669997760a804a70ffff0855bc5832b3ac87da57b19ee61ca7"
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
