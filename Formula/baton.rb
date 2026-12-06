class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.70/baton-aarch64-apple-darwin.tar.gz"
      sha256 "0e701b2c66f87f8da4e0140906b79190620b32427d547c9e52fab65df4453f23"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.70/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6e3dd42d46196db9b70b3161b579ecc5da42a904bc8385d5c2b7f800364e4b63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.70/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "277f9c5d4a4459b87a7886d98cb888552be03bc5cf92043c079c5b5f76f90f37"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.70/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9660f86ddb266abedc9b2bf2d574e8683d5590cb1e0cf2e9b7221832232adb99"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
