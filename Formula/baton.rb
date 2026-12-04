class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.28/baton-aarch64-apple-darwin.tar.gz"
      sha256 "8784d6856c815bcdc30bf6e60f1bb397b7cdee227524aeb05f3b332aa41b9519"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.28/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e37360c4b036628090a1a706528cd0e826eb57b42ca56bf0ded4339ea5061dd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.28/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d28f373cfa8331491b3529e1f74d03c5fbecdc64116cee93b1570bff6102cee2"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.28/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecd09a8be824d07d2e1966013ad7f08f20ad1bca0eae7d2f13142ea11ff2035d"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
