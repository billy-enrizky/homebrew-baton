class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.132/baton-aarch64-apple-darwin.tar.gz"
      sha256 "479459c9e184d48d7dc8c930c78c57e8c5e718962671d09e37b10f41d4629207"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.132/baton-x86_64-apple-darwin.tar.gz"
      sha256 "7f73c6cd721df99053918c16c0b25f54c976bd8d58b18da915dac1ead7a685c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.132/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74d91bc5ad5e37d7337aa5c47c51051942e51f26945374141aaf699fd535b501"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.132/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7d1838bcce66a82f55b0f5ab21dd838e3463a78a85adab7180e18d0b54d1408"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
