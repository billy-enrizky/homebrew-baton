class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.317/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d7c5ec34bc2ba8315b142238bc5190b43430c5188747be10578170c2e92eb49f"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.317/baton-x86_64-apple-darwin.tar.gz"
      sha256 "65dd6227d679f62a98c20e1cbbe7853731417e553a8547e835973820c754ccf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.317/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30185cb988055d688faab55d0efdf56f317d7789d996df620ac7bb830015b6ac"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.317/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "369b0e7059ca84e14acb66162b26254013b249c10a179f25884b8575788161f5"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
