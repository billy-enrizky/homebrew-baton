class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.315/baton-aarch64-apple-darwin.tar.gz"
      sha256 "3dd700b43fea860f0e200eef41454aa6eedbd467c71689b47b18c79918dbbce6"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.315/baton-x86_64-apple-darwin.tar.gz"
      sha256 "c55204ec654efb9ba8d9510010815d69ecd744ce24261c0661daefc1524c0762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.315/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46a4682c144e9402c0cdc18bb80b81d5b94d68abb6f6cbf8e26514dea353e7bb"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.315/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b46c9dc3c5f8c45b2a69c3a018680afc9d6ea4cba4537fbabae5c30d8a0af72b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
