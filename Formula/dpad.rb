# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. A terminal UI for Docker and Podman"
  homepage "https://github.com/spar/dpad"
  version "0.42.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.42.0/dpad-darwin-arm64.tar.gz"
      sha256 "04931206c620fcf4d2824571c8035d0a022fedc41b5eff3625ea887b974b5c9e"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.42.0/dpad-darwin-amd64.tar.gz"
      sha256 "6d4dbbfda1c5f2e56de89325f16203462e2a3d235e87bdbe36a246d517e3b9d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.42.0/dpad-linux-arm64.tar.gz"
      sha256 "3d9fe2af20331a8dd1047e741f06b797bda11454bcdd56978e5a5e6be7119c39"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.42.0/dpad-linux-amd64.tar.gz"
      sha256 "36a77df7e2e0ce0c2f2941132f4831e217fa661f952159c92fc304ea9a923daf"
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
