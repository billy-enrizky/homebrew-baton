class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.289/baton-aarch64-apple-darwin.tar.gz"
      sha256 "76994f90599374bf789b27c079c2dd4c7edb1fa043fab4421a430eb9464beafc"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.289/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7b07b596f2a1666c63aad1601cec5d064653e950b233b375b59e1e7bb0789314"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.289/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35e2c1ebfc40cbcbcef21ec5435ffd3739536a573a49b4b8818303b782e5391d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.289/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e70a88ecc239f9c313b5cd9c9474376a9b0670d2e687d97244aef0df835a73f1"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
