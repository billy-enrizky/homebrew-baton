class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.108/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1743999991b6961d6f6fa41d565c7a88a02961810ff23b43e68c802b69b7a64c"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.108/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c69189b6d2400290ab3d97a43d3033c2e528b437da2a0e4f47116bea757e7957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.108/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88bc15a7e910bb2bb25940e4279fb44ac4f3394434fc63833215fc439f005b3b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.108/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "09d160141990e6e824f29e9d1f38ba0896e98d1627aab053fb62aea0755877d4"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
