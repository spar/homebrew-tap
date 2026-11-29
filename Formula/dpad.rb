# Updated by spar/dpad's release workflow.
class Dpad < Formula
  desc "Stop juggling docker ps, stats and logs. One screen to rule them all"
  homepage "https://github.com/spar/dpad"
  version "0.20.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.20.0/dpad-darwin-arm64.tar.gz"
      sha256 "81c25f3c62aeace576f373db4eea04e815381fb0cabd6737a73fdbf15b5347f1"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.20.0/dpad-darwin-amd64.tar.gz"
      sha256 "10f3667668b0243c5d2d4e6630885e330a72fb7b4964e7914f7884abc7d5e5bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/spar/dpad/releases/download/v0.20.0/dpad-linux-arm64.tar.gz"
      sha256 "9870a5b8d94583cfdeac9a57ab651fc75a3ce0369e9a7db1fe16f30b66598ef0"
    end
    on_intel do
      url "https://github.com/spar/dpad/releases/download/v0.20.0/dpad-linux-amd64.tar.gz"
      sha256 "b36c209d13c05d630e6ddbe1bbd08f840018884bfb07e7365974a7e3b2251acc"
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
