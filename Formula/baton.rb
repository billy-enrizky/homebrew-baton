class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.92/baton-aarch64-apple-darwin.tar.gz"
      sha256 "02a9479a69ac4961ddabf8606e7db157949950d2d56d752b81fe8492f5a332bd"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.92/baton-x86_64-apple-darwin.tar.gz"
      sha256 "544fdc9206713153a042c8c847eab64af96e2dbb5d50746c3f6ec2cdb3eab96a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.92/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9928f125a5b159274336545eee7d0623d1efe87f2f2c2bc805c42f140f5a4096"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.92/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "180f13953e631b87b558fe5c846ae372733acf64ef2ef76c209aaab5495342ea"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
