class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.190/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c891ce3f68e3555b513e758d18fcf1e440eb7ac74e3f1a17fc9685369213d62e"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.190/baton-x86_64-apple-darwin.tar.gz"
      sha256 "550e1329784f0ac4d011b7d26e3a74cc0ddd9a52529f742235c447015d6ceefb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.190/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdbf85873f90a911f3b21fee5cb038f1c9fff08e72c4172c9fcf94ac91ed45d2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.190/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66972207db6e68830f73108d697824991f3669bc010d5c203b7759a0237dfe97"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
