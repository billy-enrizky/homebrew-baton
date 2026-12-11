class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.209/baton-aarch64-apple-darwin.tar.gz"
      sha256 "558e88cec9a854b11b09734cb21d6877b0662d422e0ca7113caf2229bdd9eaa5"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.209/baton-x86_64-apple-darwin.tar.gz"
      sha256 "4771fe33a96601035568025b20b89db30295f8d3036997dc14213300c033c5db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.209/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fd310ba71a054936ec64f1898c32221c6aa086d59596ef38bb82fa3ff295d66"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.209/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fe128d95e327a2a8503f8222901e32b06baff27369270ab295a3b15a28d2303"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
