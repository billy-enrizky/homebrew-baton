class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.104/baton-aarch64-apple-darwin.tar.gz"
      sha256 "5a8d40d68a5ad64a356ea880f622ff6cd020854663e7ab3af3301b7affdad10d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.104/baton-x86_64-apple-darwin.tar.gz"
      sha256 "d5879c231adecc1f34d971594e155e0ef6d3532d0e0c1d42bbdeeed29f27d591"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.104/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fbd94f73d566a8ef3151dcaf4356bc50f95c978a0d23269c69a0e6bd2be7d2d7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.104/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b107539e6f2b7d5b24935038ff23a8798311cf1675d9cd5c5752ef26c4a611fb"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
