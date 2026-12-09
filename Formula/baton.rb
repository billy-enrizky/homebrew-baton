class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.157/baton-aarch64-apple-darwin.tar.gz"
      sha256 "469dfd1637fb3fa4491caa2150097b19ad283dbb93a6c81185f92e57e7d7bc06"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.157/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c135109884ff88aeb92e8d728655c1e0b7aca911eb6452030ea1faec583b3216"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.157/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "405734413d3bb54cbb9010a1670f8a234c9b12b2f4f827162089ec8b3effd04a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.157/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eaa80cd2c82e781b6d1d265e722aa41c9e9852c784ac7a944925e865e45876aa"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
