class Baton < Formula
  desc "Terminal-first workspace for coding agent harnesses"
  homepage "https://github.com/billy-enrizky/baton"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.43/baton-aarch64-apple-darwin.tar.gz"
      sha256 "2735875e27b1af8ca0586613a2b9841de87765ecfa9f98eca24051be75b0ecc4"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.43/baton-x86_64-apple-darwin.tar.gz"
      sha256 "e263c26634179f33bb40204bae46275ee77d5d548605405a8216f9f2d0810aab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.43/baton-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f67e705d57b0e5fb770436fce9368168617235f66fb695a54e3dffd9867b2a37"
    end

    on_intel do
      url "https://github.com/billy-enrizky/baton/releases/download/v0.4.43/baton-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef40016823e4a719067749dc5a205ce227c6e07c6afd55cbe29905cdb3f73299"
    end
  end

  def install
    bin.install "baton"
  end

  test do
    assert_match "baton #{version}", shell_output("#{bin}/baton --version")
  end
end
