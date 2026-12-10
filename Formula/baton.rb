class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.170/baton-aarch64-apple-darwin.tar.gz"
      sha256 "b61ed9dbe227c007893cb8b037b1d1a36e65dcda9d81eef4cd2dd8fe0358093b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.170/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c305041f193b70bd402b9cdccc459399f3102d50cb7cebb9716dc325ee100a0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.170/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1095f1bfd463ce690da30714cd4ddd45b3a367e9facef11d73b2fd4b5151380"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.170/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "133c2add882485b85b77f977c97e766f037914e3ce38857685f15ece4b17eb5d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
