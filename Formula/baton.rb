class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.12/baton-aarch64-apple-darwin.tar.gz"
      sha256 "c8324359e6e6ba77b08e4c36988ef77e1b58e555a71c994018ec7122c3ba28d7"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.12/baton-x86_64-apple-darwin.tar.gz"
      sha256 "3dfe60eea9a60f0211bc70d8fa9e207a74d1c23d39787a79bac3458b74d9b27c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.12/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa7355078b551a5540af630e4af0000de8eb54c8ec27b6a3c5a134fab56c6759"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.12/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6396eb9981eddbbfdd4cd3a7762f14f4ee5d1d5b7ba257a00b8dde003c480a9e"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
