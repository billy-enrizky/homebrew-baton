class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.341/baton-aarch64-apple-darwin.tar.gz"
      sha256 "746321835b5c3c12ce46ec87ebb676b297df45a99c92ab47dfe87c5fbf89630a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.341/baton-x86_64-apple-darwin.tar.gz"
      sha256 "2e7f691a1f55adc354fb38d47f77911a35ae2392e12c9a98e0536c5505fa6ea0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.341/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b48086ed702a1752af56d6937cc0b142ae1853e6443ac025e7634a18c7a55d41"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.341/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4bce08b2de07508225c3fcfd80e184a046916cb96640b9ee7b0515ffa3eaa64"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
