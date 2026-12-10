class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.179/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b2feadcf34f3b433fc15e22883183c287206401de6ef929d54f14bce1ba41e3e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.179/baton-x86_64-apple-darwin.tar.gz"
      sha256 "9e06dc97d2932ca4467158a310dd5bace41fbedf283150ce1360e6cd50a2c811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.179/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "444ba012c75863a9d084c79c7615ae3ac3ec16e6950134ba2dc47d6a1969fae2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.179/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91a5349b43b2aa48303d8e45366a84f2f92eff9c07f87261c3a5edd1c3e76bc2"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
