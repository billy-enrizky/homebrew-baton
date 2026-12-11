class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.204/baton-aarch64-apple-darwin.tar.gz"
      sha256 "79c90a3e05482760bf66ec6efd9edf048c40a28faaf5124719e401668fbcd3d1"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.204/baton-x86_64-apple-darwin.tar.gz"
      sha256 "af053f00043fd7655f5a3ccb67e07f6282e34f2e00fdf75550b21d339a7614c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.204/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba27c6b13065f955de5ef0dace2bd1dc1033b808daa76443f973bbf107009400"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.204/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0baf7575582ccc1c0d35b8ec403f6d734961d81875ffc86a14718df2e73cdf55"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
