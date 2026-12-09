class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.154/baton-aarch64-apple-darwin.tar.gz"
      sha256 "264c3ff52b3b88526bb5b5d72e22e3d54f45351a621da7c6a453ecb6b1c17f1e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.154/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e0b1b743dbaa002a8455bf1d5e8caa9d4df52557f3df6d8d0a3f165d20a70fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.154/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75c1046fc95e6f5521ba1e1480f1ac9e1a7f8e3264ea3cd5670d2c43cb0387da"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.154/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "242f646009b4e961e6842df800dfc01855dea222b7a253107546982eaf85d551"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
