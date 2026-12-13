class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.263/baton-aarch64-apple-darwin.tar.gz"
      sha256 "7d6f26e8095c0021b461046495602a7870ad28c8b77178bf9b49d5d35a29fc1a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.263/baton-x86_64-apple-darwin.tar.gz"
      sha256 "067b56b3c2cec249691415a105d436a93d9b1d3a0f1d88c86f98388bb1c648ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.263/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69311d85618d33d166319a370719751727269756c33fe19d5bbaeac3bbdac135"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.263/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37c193b8aef6372e542cddeeb0f5c567ad9b6bffaaed348afc12aa6930126799"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
