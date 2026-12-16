class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.334/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d47cf6c0f5ddaccc085b78d8f6723bb022ce5f67fd441f85caa2dc9816f0137a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.334/baton-x86_64-apple-darwin.tar.gz"
      sha256 "399bf4aa1961978e364ba7aa2f65faa7132bc249dec314b2f2273aa9af46f45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.334/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b615297bd64947b8498ac23947033a82aa0a656260790b10b2a8e28fd542b12"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.334/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0025b26596617c3c8cac4b552637b3a69c9f7e3f5cfb92d58bc03af322f7fa7d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
