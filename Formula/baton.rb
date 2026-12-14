class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.303/baton-aarch64-apple-darwin.tar.gz"
      sha256 "bea1eaef1a64b903b16790b41fa2b65d76da1fef2a251f7d6fcf551ae392a79f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.303/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4636cde99300cb92a9c093537e1987f7ece36bdc120794a9c6e4363ec6631d5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.303/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3add8e1bfedb31bb50efda2787d15b373c884f71a0e57b325b1babb8eaa37111"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.303/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab3e9737bb6de4cdb0818012e79ed30ee4e00f26204a2ac2f76f199a9bda39dc"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
