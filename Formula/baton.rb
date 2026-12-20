class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.369/baton-aarch64-apple-darwin.tar.gz"
      sha256 "848bb86ca80c94ccd0166e36fc37804b227117674eff3f2e81e4244d10a4a805"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.369/baton-x86_64-apple-darwin.tar.gz"
      sha256 "ca619e7974de482bfe18c33559c96610a462aeaa5b031fda72dfbb26c115a65c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.369/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d956668f06ced1be23c71e13fd2fd310dc0b82f8c7d92a43905f397994d1cdc9"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.369/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ed57106a9aa1a2afe542d3fc43ee707deba09c85ed6e5cb60a85722916e0a58"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
