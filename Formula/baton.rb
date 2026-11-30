class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.8/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3b3563f66ffa23e155f1ebb7cdc15738e248b72a30566ca998d1137c989cb82e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.8/baton-x86_64-apple-darwin.tar.gz"
      sha256 "13391dc4454506f363d39e4e7858bdb98c852e7c58d0b8c6f7d149a22751bc73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.8/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da5ac7111b6ba8e3be6fbfccb7cac24d816f453cb87779db6b0039c497d2bac8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.8/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c52e036109d59205bb50adb677ce6d2cc22f8a6a56144cbe7d5d8a27289b4399"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
