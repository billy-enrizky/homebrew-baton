class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.258/baton-aarch64-apple-darwin.tar.gz"
      sha256 "030655a316fe634fe8b4e93296f5a70ba14c1271d5072e0e86dc0ccf32e1ae12"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.258/baton-x86_64-apple-darwin.tar.gz"
      sha256 "1cedf55eab6f63b8d00b497dd6261a83acd085e1de4aa799107b8003a77fe69b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.258/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50846a9f1d750df7f1ab938d80464fcd075d65ed2e20df803576f86b87d6b27b"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.258/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c519e89075e78471e385088fe5863b97ceefaa31faa59eaea5cc90841a1ea01"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
