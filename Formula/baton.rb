class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.288/baton-aarch64-apple-darwin.tar.gz"
      sha256 "db9f3cad235ddac881e4c87d34529c2291e2e5f2b899640f71dd1049330e7dd8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.288/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2c46660cc0aa7c7811b4fda1d976e0305693d3aa5fb55c35df84307d44a2d6e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.288/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "477dcbfeaf0d08be8887f527dd0ce00f92f5f56edbe9a82b3ebb336395f30404"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.288/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b487c02d5793d552356fb10ea2bcb67e0e104933bb4fc204dcd62ae14bd31791"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
