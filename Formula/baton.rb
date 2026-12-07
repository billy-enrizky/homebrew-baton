class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.86/baton-aarch64-apple-darwin.tar.gz"
      sha256 "1e3d0e39fddeebedeb1680a6cae85b01ad16ef2a2216dc428fd11eebbc9c48ae"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.86/baton-x86_64-apple-darwin.tar.gz"
      sha256 "bc2f5aede8b730c9599b2daf83b39b29c531bae73ddd1b442e603ededf3a41b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.86/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e18f9eda3a2b21aedb22fada5f6935f08f5fa435203768e735bd3ec10d0bf91"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.86/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8545e25a77f1d489014915315526de422db6fc6d534831bb76bebfc61f34e126"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
