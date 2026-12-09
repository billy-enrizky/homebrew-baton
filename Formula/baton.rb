class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.159/baton-aarch64-apple-darwin.tar.gz"
      sha256 "a81d3f29345f1c66bfb4f3cd015cf0863423581b3371e7093d91511b89d54db8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.159/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c6e7b19d5c0eee7542273507d2c7bcc415662c34eae93aaaadbf6e72e1b0ac37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.159/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28b3affff2a337024a6a70c84c87115a4e3ee034a7738b072b86e33041657dde"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.159/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6b6d2c7b031a623855f545e354efa0f17d172278259bc23bb4c43ef8fb7fdd1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
