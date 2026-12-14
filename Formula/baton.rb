class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.295/baton-aarch64-apple-darwin.tar.gz"
      sha256 "bc374ee25d4bc8bdb132802d074d2c06d89f368cb303dbbd6dc8d2df0474d980"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.295/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4e07ad2be3b673a894fe83f0f756499a290872c6d075504a13b2c85de74599f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.295/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65acfdf9273761018d9df1cad42c30a6d059bd067f4db6e73c1d8427fb5a1d5d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.295/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "380885aefb0cd2cbdd2e1e301b800da73553ba88983c3aff1a64390a7f940760"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
