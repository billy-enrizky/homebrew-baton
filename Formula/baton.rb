class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.415/baton-aarch64-apple-darwin.tar.gz"
      sha256 "202d06cd8512e4c2c9d28245a38f510b0ef57f7bcce22496b762dadae5f44503"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.415/baton-x86_64-apple-darwin.tar.gz"
      sha256 "975c497778c1b8acfe0acf087f275474d29b62ad7f460f329640e8695c6c01bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.415/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a0405e5cbea489524a4ce1680b1ded50bc7aa226d7bfa5f3865c680ffc0784d"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.415/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7fb84de06d3e3e1c60a92e47ac110f7b71b6c4a43f6a8a0bddfae2cd4198e92b"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
