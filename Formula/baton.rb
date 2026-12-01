class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.20/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1b9823105abbb5c639e86fd41e7ab4c9609524fff271f58cea1ca096f4cb31b9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.20/baton-x86_64-apple-darwin.tar.gz"
      sha256 "b632ed09b8152c0456cc2ffc3d61dbcbb6ee3478add1049181413149ae7f2ede"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.20/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e30201ba3b9c58bf18b7c230898e006e9eb723f7456e020deb8c0238e952e40"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.20/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b87d52e6895de2670d44c244bffcc190399aa2c83cf49b2fad921482204ee5e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
