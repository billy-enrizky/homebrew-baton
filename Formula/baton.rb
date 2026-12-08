class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.119/baton-aarch64-apple-darwin.tar.gz"
      sha256 "e943a9e5cddc35e4f6240da24c4bcc45a5ab62ffc36dd56939ccf5beea6c8342"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.119/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e24ceff11ba67291c9b2a8993651d2daf5ce4b4f6d6af2276d21e2a19fefd923"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.119/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d1c81b112b523822cb05a703eb88ffdfbc7b1620965ce6dc8cb9cccf3624837"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.119/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eb35486a654d2653495f021dca2815fd7b6c1528daa39f92b3cf6225d4a7390"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
