class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.413/baton-aarch64-apple-darwin.tar.gz"
      sha256 "83582f7b1b82993bcc8121c49e65269e9e4d26564be5428e1ffb3fc2033e7e78"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.413/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b0c9dd56f5c0bdb89abfb84cb3f4ccbcfb4dfb47f33087f4f5edc5e0e424839c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.413/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0788287e65593c7a33328cb97f7d01619642fd7ccfec1f0abd2d703b23081761"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.413/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9730f291d7aeb5d458c6ee07007dde83dabc068272f0b2d766d7eb16b040d89"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
