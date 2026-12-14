class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.291/baton-aarch64-apple-darwin.tar.gz"
      sha256 "af09a97fa9603f2833cdf45a9ca5141fd9361321103a28124d9a6f8b0bb5e911"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.291/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ad49e3e9c65081a763785ac90976beed62b54c9e641aebd9fd781c060ad35cfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.291/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a1442a9c05426f7cd8e784ab4a4d952ef7be40dac62d6675c4e7bb1d119c7ea"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.291/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cfbc7205b9eb6493765b0e95a6e3a33e59bb835ff543816a09eafd52d90c2dc"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
