class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.217/baton-aarch64-apple-darwin.tar.gz"
      sha256 "49a444b6784107585d489b2fbf3cb437dad2aa20159452b218a92d2515b0e36a"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.217/baton-x86_64-apple-darwin.tar.gz"
      sha256 "6ec2d6db3376f552c1538f2043a1cba8ce2fc06154d8190fa1662a51d64588ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.217/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e501ff105fdfe8128f47226012bd6638141accec5f232b958147944b055e7b8"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.217/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e946a1f349566cb898e3f68f6e0effe2be21dbe9f53f0513079d9676aa5546e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
