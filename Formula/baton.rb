class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.54/baton-aarch64-apple-darwin.tar.gz"
      sha256 "d57308a38db926855d98dfda828bb289a9df8453f6032831d16058b7ac37419b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.54/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c1e03cdbcf8bf53c84744f7ca044114c6cff28408b2574cc05072365ca997d36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.54/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a39ee3a62bec666f81ed529d96b0adefe472c32abf33ce6e3121f3dce26507ec"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.54/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4e40267e4818056c88c19a3b7b1e1b8b1b020058eea71d3bd5428b8cd44f17b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
